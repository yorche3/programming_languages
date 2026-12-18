#!/usr/bin/env bash
# Isolated, partial Glot regression suite; no real remotes or delegates.
set -euo pipefail

if [[ "${1:-}" != --isolated-child ]]; then
    exec env -i PATH="$PATH" LANG=C.UTF-8 GIT_CONFIG_NOSYSTEM=1 \
        GIT_CONFIG_GLOBAL=/dev/null GIT_ALLOW_PROTOCOL=file \
        bash "$0" --isolated-child "${@}"
fi
shift

source_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
work="$(mktemp -d "${TMPDIR:-/tmp}/glot-isolated.XXXXXX")"
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$work/home" "$work/tool" "$work/state" "$work/config" "$work/data" "$work/bin"
cp -- "$source_dir/glot.sh" "$work/tool/glot.sh"
cp -R -- "$source_dir/data" "$source_dir/prompts" "$source_dir/completions" "$work/tool/"
export HOME="$work/home" XDG_STATE_HOME="$work/state" XDG_CONFIG_HOME="$work/config" XDG_DATA_HOME="$work/data"
export GLOT_DATA_DIR="$work/tool/data" GLOT_STATE_FILE="$work/state/sprint"
export GIT_AUTHOR_NAME='Glot test' GIT_AUTHOR_EMAIL='glot-test@example.invalid'
export GIT_COMMITTER_NAME="$GIT_AUTHOR_NAME" GIT_COMMITTER_EMAIL="$GIT_AUTHOR_EMAIL"
export PATH="$work/bin:$PATH"
tool="$work/tool/glot.sh"
passed=0
failed=0
out="" err="" rc=0

check() {
    local name="$1"
    shift
    if "$@"; then
        passed=$((passed + 1))
    else
        failed=$((failed + 1))
        printf 'FAIL: %s\n' "$name" >&2
        printf '  rc=%s stdout=%s stderr=%s\n' "$rc" "$out" "$err" >&2
    fi
}

run() {
    rc=0
    "$tool" "$@" >"$work/stdout" 2>"$work/stderr" || rc=$?
    out="$(cat "$work/stdout")"
    err="$(cat "$work/stderr")"
}

resolve_model() {
    rc=0
    bash -c '
        set -euo pipefail
        source "$1"
        _glot_dry_run=1
        _glot_model_resolve "$2" "$3" "$4" "$5"
        printf "%s|%s|%s\n" "$GLOT_DELEGATE_ROUTE" "$GLOT_DELEGATE_MODEL" "$GLOT_DELEGATE_EFFORT"
    ' _ "$tool" "$1" "$2" "${3:-}" "${4:-}" >"$work/stdout" 2>"$work/stderr" || rc=$?
    out="$(cat "$work/stdout")"
    err="$(cat "$work/stderr")"
}

fixture() {
    local name="$1"
    export GLOT_ROOT="$work/$name"
    mkdir -p "$GLOT_ROOT/docs/core/algorithms" "$GLOT_ROOT/php/core/algorithms/efficient_sort"
    git init -q -b main "$GLOT_ROOT"
    git init -q -b main "$GLOT_ROOT/php"
    printf '[submodule "php"]\n\tpath = php\n\turl = ../php.git\n' >"$GLOT_ROOT/.gitmodules"
    : >"$GLOT_ROOT/docs/core/algorithms/01_Efficient_Sort.md"
    printf 'build/\n' >"$GLOT_ROOT/php/.gitignore"
    mkdir -p "$GLOT_ROOT/php/build"
    printf 'generated\n' >"$GLOT_ROOT/php/build/cache"
    printf 'base\n' >"$GLOT_ROOT/php/core/algorithms/efficient_sort/example"
    git -C "$GLOT_ROOT/php" add .gitignore core
    git -C "$GLOT_ROOT/php" add -f build/cache
    git -C "$GLOT_ROOT/php" commit -qm base
    git -C "$GLOT_ROOT/php" switch -qc feat/algorithms/efficient-sort
    printf 'sprint\n' >"$GLOT_ROOT/php/core/algorithms/efficient_sort/example"
    git -C "$GLOT_ROOT/php" commit -qam sprint
    printf 'lang=php\nphase=algorithms\nmodule=efficient_sort\nbranch=feat/algorithms/efficient-sort\n' >"$GLOT_STATE_FILE"
}

fixture happy
run -n integrate
check 'dry-run succeeds' test "$rc" -eq 0
check 'dry-run includes merge' test "${out#*merge --no-ff}" != "$out"
check 'dry-run leaves branch unchanged' test "$(git -C "$GLOT_ROOT/php" branch --show-current)" = feat/algorithms/efficient-sort
check 'missing upstream is explained' test "${err#*no upstream}" != "$err"

run artifacts
check 'tracked ignored file reported' test "$out" = build/cache
printf 'local change\n' >"$GLOT_ROOT/php/build/cache"
run integrate
check 'dirty tracked ignored file blocks merge' test "$rc" -ne 0
check 'dirty file preserved' grep -q 'local change' "$GLOT_ROOT/php/build/cache"
check 'diagnostic command suggested' test "${err#*glot artifacts}" != "$err"
printf 'generated\n' >"$GLOT_ROOT/php/build/cache"
printf 'untracked\n' >"$GLOT_ROOT/php/untracked"
run integrate
check 'untracked work blocks merge' test "$rc" -ne 0
check 'untracked work preserved' test -f "$GLOT_ROOT/php/untracked"
rm -- "$GLOT_ROOT/php/untracked"

gitdir="$(git -C "$GLOT_ROOT/php" rev-parse --absolute-git-dir)"
: >"$gitdir/MERGE_HEAD"
run integrate
check 'ongoing merge blocks integration' test "$rc" -ne 0
check 'ongoing merge preserved' test -f "$gitdir/MERGE_HEAD"
rm -- "$gitdir/MERGE_HEAD"

rc=0
(cd "$GLOT_ROOT/php/core/algorithms/efficient_sort" && "$tool" integrate >"$work/stdout" 2>"$work/stderr") || rc=$?
out="$(cat "$work/stdout")"
err="$(cat "$work/stderr")"
check 'inner working directory blocks switching' test "$rc" -ne 0
check 'inner working directory remains intact' test -d "$GLOT_ROOT/php/core/algorithms/efficient_sort"
check 'inner working directory leaves branch unchanged' test "$(git -C "$GLOT_ROOT/php" branch --show-current)" = feat/algorithms/efficient-sort

printf 'lang=php\nphase=algorithms\nmodule=other\nbranch=feat/algorithms/efficient-sort\n' >"$GLOT_STATE_FILE"
run integrate php algorithms/efficient_sort
check 'different saved target rejected' test "$rc" -ne 0
printf 'lang=php\nphase=algorithms\nmodule=efficient_sort\nbranch=feat/algorithms/efficient-sort\n' >"$GLOT_STATE_FILE"
run integrate
check 'integration succeeds' test "$rc" -eq 0
check 'integration stdout is only the merge commit' test "$out" = "$(git -C "$GLOT_ROOT/php" rev-parse HEAD)"
check 'main is active' test "$(git -C "$GLOT_ROOT/php" branch --show-current)" = main
check 'merge has two parents' test "$(git -C "$GLOT_ROOT/php" rev-list --parents -n 1 HEAD | wc -w)" -eq 3
check 'no remote configured or contacted' test -z "$(git -C "$GLOT_ROOT/php" remote)"
git -C "$GLOT_ROOT/php" switch -q feat/algorithms/efficient-sort
run integrate
check 'already integrated branch is rejected' test "$rc" -ne 0
check 'already integrated branch remains active' test "$(git -C "$GLOT_ROOT/php" branch --show-current)" = feat/algorithms/efficient-sort

fixture published
git clone -q --bare "$GLOT_ROOT/php" "$work/published-origin.git"
git -C "$GLOT_ROOT/php" remote add origin "$work/published-origin.git"
git -C "$GLOT_ROOT/php" update-ref refs/remotes/origin/feat/algorithms/efficient-sort \
    "$(git -C "$GLOT_ROOT/php" rev-parse feat/algorithms/efficient-sort)"
git -C "$GLOT_ROOT/php" branch -q --set-upstream-to=origin/feat/algorithms/efficient-sort feat/algorithms/efficient-sort
remote_main="$(git -C "$work/published-origin.git" rev-parse refs/heads/main)"
remote_sprint="$(git -C "$work/published-origin.git" rev-parse refs/heads/feat/algorithms/efficient-sort)"
mkdir -p "$work/git-audit-bin"
cat >"$work/git-audit-bin/git" <<'EOF'
#!/usr/bin/env bash
for arg in "$@"; do
    if [[ "$arg" == push ]]; then
        printf 'push attempted\n' >>"$GLOT_GIT_AUDIT"
        exit 97
    fi
done
exec "$GLOT_REAL_GIT" "$@"
EOF
chmod +x "$work/git-audit-bin/git"
GLOT_REAL_GIT="$(command -v git)" GLOT_GIT_AUDIT="$work/git-push-attempts" \
    PATH="$work/git-audit-bin:$PATH" run integrate
check 'integration with a published sprint succeeds' test "$rc" -eq 0
check 'integration creates a local merge for the published sprint' test "$(git -C "$GLOT_ROOT/php" rev-list --parents -n 1 HEAD | wc -w)" -eq 3
check 'integration does not attempt to push' test ! -e "$work/git-push-attempts"
check 'integration leaves remote main unchanged' test "$(git -C "$work/published-origin.git" rev-parse refs/heads/main)" = "$remote_main"
check 'integration leaves the remote sprint branch unchanged' test "$(git -C "$work/published-origin.git" rev-parse refs/heads/feat/algorithms/efficient-sort)" = "$remote_sprint"
check 'integration reminds the author to push main' test "${err#*no push or directory change}" != "$err"

fixture conflict
git -C "$GLOT_ROOT/php" switch -q main
printf 'main edit\n' >"$GLOT_ROOT/php/core/algorithms/efficient_sort/example"
git -C "$GLOT_ROOT/php" commit -qam 'main change'
git -C "$GLOT_ROOT/php" switch -q feat/algorithms/efficient-sort
run integrate
check 'conflict returns failure' test "$rc" -ne 0
check 'conflicted merge stays on main' test "$(git -C "$GLOT_ROOT/php" branch --show-current)" = main
check 'merge state preserved' test -f "$(git -C "$GLOT_ROOT/php" rev-parse --absolute-git-dir)/MERGE_HEAD"
check 'conflict is visible' test "$(git -C "$GLOT_ROOT/php" status --porcelain | cut -c1-2)" = UU
run integrate
check 'retry cannot overwrite conflict' test "$rc" -ne 0
check 'retry preserves conflict' test -f "$(git -C "$GLOT_ROOT/php" rev-parse --absolute-git-dir)/MERGE_HEAD"

fixture no-identity
git -C "$GLOT_ROOT/php" config user.useConfigOnly true
rc=0
env -u GIT_AUTHOR_NAME -u GIT_AUTHOR_EMAIL -u GIT_COMMITTER_NAME -u GIT_COMMITTER_EMAIL \
    "$tool" integrate >"$work/stdout" 2>"$work/stderr" || rc=$?
out="$(cat "$work/stdout")"
err="$(cat "$work/stderr")"
check 'missing Git identity blocks merge' test "$rc" -ne 0
check 'missing Git identity is explained' test "${err#*Git identity}" != "$err"
check 'missing identity leaves branch unchanged' test "$(git -C "$GLOT_ROOT/php" branch --show-current)" = feat/algorithms/efficient-sort

fixture save
printf 'documentation\n' >"$GLOT_ROOT/php/README.md"
run save 8
check 'save 8 succeeds without push' test "$rc" -eq 0
check 'save 8 explains missing upstream' test "${err#*push -u origin feat/algorithms/efficient-sort}" != "$err"
check 'save 8 suggests local integration' test "${err#*glot integrate php algorithms/efficient_sort}" != "$err"
check 'save 8 reports tracked ignored candidates' test "${err#*glot artifacts php}" != "$err"
check 'save 8 has no remote configured' test -z "$(git -C "$GLOT_ROOT/php" remote)"
git -C "$GLOT_ROOT/php" switch -q main
run pointer php algorithms/efficient_sort
check 'pointer rejects unintegrated sprint without fetching' test "$rc" -ne 0
check 'pointer indicates which branch to activate' test "${err#*switch feat/algorithms/efficient-sort}" != "$err"
check 'pointer suggests local integration' test "${err#*glot integrate php algorithms/efficient_sort}" != "$err"
git -C "$GLOT_ROOT/php" branch -q --set-upstream-to=main feat/algorithms/efficient-sort
run pointer php algorithms/efficient_sort
check 'pointer checks the sprint branch upstream, not main' test "${err#*push -u origin}" = "$err"

run prompt docs-module php algorithms/efficient_sort
check 'module prompt succeeds' test "$rc" -eq 0
check 'module prompt has step outcome' test "${out#*Paso 7 completado: SÍ}" != "$out"
run prompt docs-language php algorithms/efficient_sort
check 'language prompt succeeds' test "$rc" -eq 0
check 'language prompt has step outcome' test "${out#*Paso 8 completado: SÍ / NO}" != "$out"
run -n scaffold ballerina algorithms/efficient_sort
check 'unregistered language is rejected' test "$rc" -ne 0

cat >"$work/bin/agy" <<'EOF'
#!/usr/bin/env bash
[[ "$#" == 1 && "$1" == models ]] || exit 2
printf 'gemini-4-hydrogen-low\ngemini-4-hydrogen-high\n'
EOF
chmod +x "$work/bin/agy"
for request in scaffold correct validate docs-module docs-language; do
    resolve_model cop "$request"
    check "Copilot economy $request uses Haiku high" test "$out" = 'cop|claude-haiku-5.5|high'
done
resolve_model cop docs-module gemini
check 'Copilot economy override inherits high' test "$out" = 'cop|gemini-4-hydrogen|high'
resolve_model cop docs-module argon low
check 'explicit effort overrides Copilot default' test "$out" = 'cop|gemini-4-argon|low'
GLOT_EFFORT=medium resolve_model cop docs-module
check 'environment effort overrides Copilot default' test "$out" = 'cop|claude-haiku-5.5|medium'
GLOT_EFFORT=medium resolve_model cop docs-module haiku low
check 'explicit effort wins over environment' test "$out" = 'cop|claude-haiku-5.5|low'
resolve_model cop suite haiku
check 'Haiku remains restricted to economy requests' test "$rc" -eq 2
resolve_model cop contract_stub
check 'Copilot balanced remains Terra low' test "$out" = 'cop|gpt-6.1-terra|low'
resolve_model cop implement
check 'Copilot deep remains Sonnet medium' test "$out" = 'cop|claude-sonnet-5.5|medium'
resolve_model agy docs-module
check 'AGY economy remains Hydrogen low' test "$out" = 'agy|gemini-4-hydrogen-low|low'
resolve_model agy contract_stub
check 'AGY balanced remains Hydrogen low' test "$out" = 'agy|gemini-4-hydrogen-low|low'
resolve_model agy docs-module gemini high
check 'AGY explicit effort still applies' test "$out" = 'agy|gemini-4-hydrogen-high|high'
resolve_model open-router docs-module
check 'OpenRouter default remains without effort' test "$out" = 'open-router|deepseek/deepseek-v4.1-flash-1017|-'
resolve_model open-router docs-module qwen
check 'OpenRouter override retains low effort' test "$out" = 'open-router|qwen/qwen3.8-max-0902|low'
resolve_model open-router docs-module qwen high
check 'OpenRouter explicit effort still applies' test "$out" = 'open-router|qwen/qwen3.8-max-0902|high'
cp -- "$work/tool/data/model_options.tsv" "$work/options-backup"
printf 'copilot\tinvalid\tdocs-module\tlow\t-\t-\thigh\n' >>"$work/tool/data/model_options.tsv"
resolve_model cop docs-module
check 'invalid adapter default is rejected' test "$rc" -ne 0
check 'invalid adapter default has a diagnostic' test "${err#*invalid model adapters}" != "$err"
cp -- "$work/options-backup" "$work/tool/data/model_options.tsv"
run set copilot-model default
run get copilot-model
check 'Copilot default alias resolves to Haiku' test "$out" = claude-haiku-5.5
run unset copilot-model

cat >"$work/bin/copilot" <<'EOF'
#!/usr/bin/env bash
touch "${GLOT_COPILOT_STUB_MARKER:?}"
printf 'Unexpected invocation of the Copilot stub\n' >&2
exit 99
EOF
chmod +x "$work/bin/copilot"
export GLOT_COPILOT_STUB_MARKER="$work/copilot-invoked"
run -n validate php algorithms/efficient_sort
check 'validation plan succeeds without invoking Copilot' test "$rc" -eq 0
check 'validation plan selects Haiku high' test "${out#*--model claude-haiku-5.5 --reasoning-effort high}" != "$out"
check 'native validation plan denies writes' test "${out#*--deny-tool write}" != "$out"
check 'native validation plan uses the AI credit cap' test "${out#*--max-ai-credits 30}" != "$out"
check 'validation plan does not write evidence' test ! -e "$GLOT_ROOT/docs/evidence/algorithms/efficient_sort/php.validate.md"
run -n validate --delegate open-router --model qwen --effort high php algorithms/efficient_sort
check 'OpenRouter validation plan succeeds without credentials' test "$rc" -eq 0
check 'OpenRouter plan uses its real model and effort' test "${out#*--model qwen/qwen3.8-max-0902 --reasoning-effort high}" != "$out"
check 'OpenRouter validation plan denies writes' test "${out#*--deny-tool write}" != "$out"
check 'OpenRouter plan does not use native AI credit caps' test "${out#*--max-ai-credits}" = "$out"
run -n validate --delegate open-router --effort low php algorithms/efficient_sort
check 'OpenRouter rejects unsupported default effort' test "$rc" -eq 2
check 'unsupported effort has a diagnostic' test "${err#*does not support effort}" != "$err"
run -n validate --delegate open-router --model argon php algorithms/efficient_sort
check 'OpenRouter rejects documentation-only model for validation' test "$rc" -eq 2
run -n validate --delegate antigravity php algorithms/efficient_sort
check 'validation rejects AGY without verified read-only enforcement' test "$rc" -eq 2
COPILOT_PROVIDER_BASE_URL=https://unrelated.invalid/v1 run -n validate --delegate open-router php algorithms/efficient_sort
check 'OpenRouter rejects a conflicting endpoint' test "$rc" -eq 2
check 'conflicting endpoint has a diagnostic' test "${err#*endpoint conflicts}" != "$err"
COPILOT_PROVIDER_API_KEY=synthetic-secret run -n validate --delegate open-router --model qwen php algorithms/efficient_sort
check 'OpenRouter validation preview accepts a synthetic credential' test "$rc" -eq 0
check 'validation preview does not print the synthetic credential' test "${out#*synthetic-secret}" = "$out" -a "${err#*synthetic-secret}" = "$err"
check 'validation previews do not invoke Copilot' test ! -e "$GLOT_COPILOT_STUB_MARKER"
check 'validation previews do not write evidence' test ! -e "$GLOT_ROOT/docs/evidence/algorithms/efficient_sort/php.validate.md"

fixture cycle
cp -R -- "$work/tool" "$GLOT_ROOT/glot"
mkdir -p "$GLOT_ROOT/php/core/algorithms/naive_sort"
: >"$GLOT_ROOT/docs/core/algorithms/02_Naive_Sort.md"
printf 'core.algorithms.naive_sort pending 1/50 (Ada)\n' >"$GLOT_ROOT/docs/ROADMAP.md"
printf '# Cierre\n' >"$GLOT_ROOT/docs/ROADMAP_UPDATE_CHECKLIST.md"
printf 'lang=php\nphase=algorithms\nmodule=naive_sort\nbranch=feat/algorithms/efficient-sort\n' >"$GLOT_STATE_FILE"
git -C "$GLOT_ROOT" add .gitmodules docs
git -C "$GLOT_ROOT" update-index --add --cacheinfo "160000,$(git -C "$GLOT_ROOT/php" rev-parse HEAD),php"
git -C "$GLOT_ROOT" commit -qm base

run new php algorithms/naive_sort
check 'new succeeds in the synthetic module' test "$rc" -eq 0
run scaffold php algorithms/naive_sort
check 'PHP scaffold succeeds in the synthetic module' test "$rc" -eq 0
module_dir="$GLOT_ROOT/php/core/algorithms/naive_sort"
check 'PHP scaffold creates its source' test -f "$module_dir/src/NaiveSort.php"
check 'PHP scaffold creates its configuration' test -f "$module_dir/composer.json"
printf 'authored configuration\n' >"$module_dir/composer.json"
run scaffold php algorithms/naive_sort
check 'PHP scaffold can be repeated' test "$rc" -eq 0
check 'PHP scaffold preserves authored configuration' grep -qx 'authored configuration' "$module_dir/composer.json"
printf '# module\n' >"$module_dir/README.md"
printf '# phase\n' >"$GLOT_ROOT/php/core/algorithms/README.md"
git -C "$GLOT_ROOT/php" add core
git -C "$GLOT_ROOT/php" commit -qm 'synthetic module'

run close php algorithms/naive_sort
check 'close rejects an outdated committed gitlink' test "$rc" -ne 0
check 'outdated gitlink is explained' test "${err#*pointer does not point}" != "$err"
git -C "$GLOT_ROOT" update-index --cacheinfo "160000,$(git -C "$GLOT_ROOT/php" rev-parse HEAD),php"
git -C "$GLOT_ROOT" commit -qm 'synthetic pointer'
run close php algorithms/naive_sort
check 'close rejects missing evidence' test "$rc" -ne 0
check 'missing evidence is explained' test "${err#*evidence is missing}" != "$err"

cat >"$work/bin/composer" <<'EOF'
#!/usr/bin/env bash
printf 'synthetic composer: %s\n' "$*"
exit "${STUB_TEST_EXIT:-0}"
EOF
cat >"$work/bin/php" <<'EOF'
#!/usr/bin/env bash
printf 'synthetic php: %s\n' "$*"
exit "${STUB_VERIFY_EXIT:-0}"
EOF
chmod +x "$work/bin/composer" "$work/bin/php"
acta="$GLOT_ROOT/docs/evidence/algorithms/naive_sort/php.md"
run -n evidence php algorithms/naive_sort
check 'evidence preview succeeds' test "$rc" -eq 0
check 'evidence preview does not write a record' test ! -e "$acta"
STUB_TEST_EXIT=1 run evidence php algorithms/naive_sort
check 'evidence reports a failing synthetic test' test "$rc" -eq 4
check 'failing evidence records the verdict' grep -qx 'verdict=red' "$acta"
check 'failing evidence records the test status' grep -qx 'test_exit=1' "$acta"
run close php algorithms/naive_sort
check 'close rejects red evidence' test "$rc" -eq 4
check 'red evidence leaves the roadmap unchanged' grep -q '1/50 (Ada)' "$GLOT_ROOT/docs/ROADMAP.md"
STUB_VERIFY_EXIT=1 run evidence php algorithms/naive_sort
check 'evidence reports a failing synthetic verifier' test "$rc" -eq 4
check 'failing verifier status is recorded' grep -qx 'verify_exit=1' "$acta"
check 'failing verifier produces red evidence' grep -qx 'verdict=red' "$acta"
run evidence php algorithms/naive_sort
check 'evidence succeeds with synthetic runners' test "$rc" -eq 0
check 'green evidence records the verdict' grep -qx 'verdict=green' "$acta"
check 'evidence records the synthetic test output' grep -q 'synthetic composer: test' "$acta"
check 'evidence records the synthetic verifier output' grep -q 'synthetic php: -l src/NaiveSort.php' "$acta"
mv "$module_dir/README.md" "$module_dir/README.tmp"
run close php algorithms/naive_sort
check 'close rejects a missing module README' test "$rc" -eq 4
mv "$module_dir/README.tmp" "$module_dir/README.md"
mv "$GLOT_ROOT/php/core/algorithms/README.md" "$GLOT_ROOT/php/core/algorithms/README.tmp"
run close php algorithms/naive_sort
check 'close rejects a missing phase README' test "$rc" -eq 4
mv "$GLOT_ROOT/php/core/algorithms/README.tmp" "$GLOT_ROOT/php/core/algorithms/README.md"
run -n close php algorithms/naive_sort
check 'close preview succeeds' test "$rc" -eq 0
check 'close preview leaves the roadmap unchanged' grep -q '1/50 (Ada)' "$GLOT_ROOT/docs/ROADMAP.md"
run close php algorithms/naive_sort
check 'close succeeds with green evidence and READMEs' test "$rc" -eq 0
check 'close adds PHP to the synthetic roadmap' grep -q '2/50 (Ada, PHP)' "$GLOT_ROOT/docs/ROADMAP.md"
check 'close records the evidence in the synthetic checklist' grep -q 'docs/evidence/algorithms/naive_sort/php.md' "$GLOT_ROOT/docs/ROADMAP_UPDATE_CHECKLIST.md"
run close php algorithms/naive_sort
check 'repeating close is idempotent' test "$rc" -eq 0
check 'repeating close does not duplicate the checklist' test "$(grep -c 'Lenguaje(s) / Language(s): php' "$GLOT_ROOT/docs/ROADMAP_UPDATE_CHECKLIST.md")" -eq 1

nested_root="$work/nested-root"
nested_module="$nested_root/crystal/core/algorithms/naive_sort"
mkdir -p "$nested_root/docs/core/algorithms" "$nested_module/spec" "$work/nested-state"
printf '[submodule "crystal"]\n\tpath = crystal\n\turl = ../crystal.git\n' >"$nested_root/.gitmodules"
: >"$nested_root/docs/core/algorithms/02_Naive_Sort.md"
printf 'name: naive_sort\n' >"$nested_module/shard.yml"
printf 'authored source\n' >"$nested_module/source.cr"
git init -q -b main "$nested_root"
git init -q -b main "$nested_root/crystal"
git -C "$nested_root/crystal" add core
git -C "$nested_root/crystal" commit -qm base
git -C "$nested_root" add .gitmodules docs
git -C "$nested_root" update-index --add --cacheinfo "160000,$(git -C "$nested_root/crystal" rev-parse HEAD),crystal"
git -C "$nested_module" init -q

run_nested() {
    local dir="$1"
    shift
    rc=0
    (cd "$dir" && env -u GLOT_ROOT -u GLOT_STATE_FILE GLOT_STATE_DIR="$work/nested-state" \
        "$tool" "$@") >"$work/stdout" 2>"$work/stderr" || rc=$?
    out="$(cat "$work/stdout")"
    err="$(cat "$work/stderr")"
}

for assignment in 'lang crystal' 'phase algorithms' 'module naive_sort'; do
    read -r key value <<<"$assignment"
    run_nested "$nested_root" set "$key" "$value"
    check "nested fixture stores $key" test "$rc" -eq 0
done
run_nested "$nested_root" path
root_state="$out"
check 'nested fixture resolves root state' test "$rc" -eq 0
run_nested "$nested_module" path
check 'nested Git resolves the same state file' test "$out" = "$root_state"
run_nested "$nested_module" get lang
check 'nested Git reads the existing sprint' test "$out" = crystal
run_nested "$nested_module" -n scaffold
check 'nested Git scaffold preview succeeds' test "$rc" -eq 0
check 'nested Git preview reports safe cleanup' test "${err#*remove generated Git if safe}" != "$err"
check 'nested Git preview preserves Git' test -d "$nested_module/.git"
check 'nested Git preview does not create gitignore' test ! -e "$nested_module/.gitignore"
run_nested "$nested_module" scaffold
check 'nested Git scaffold succeeds' test "$rc" -eq 0
check 'nested Git scaffold removes empty generated Git' test ! -e "$nested_module/.git"
check 'nested Git scaffold preserves authored source' grep -qx 'authored source' "$nested_module/source.cr"
check 'nested Git scaffold creates gitignore' test -f "$nested_module/.gitignore"
check 'nested Git scaffold preserves parent Git' test -d "$nested_root/crystal/.git"
run_nested "$nested_module" scaffold
check 'nested Git scaffold can be repeated' test "$rc" -eq 0
git -C "$nested_module" init -q
git -C "$nested_module" config user.name authored
run_nested "$nested_module" scaffold
check 'nested Git with authored configuration is rejected' test "$rc" -eq 4
check 'nested Git rejection is explained' test "${err#*pre-existing nested Git}" != "$err"
check 'nested Git with authored configuration is preserved' test "$(git -C "$nested_module" config --local user.name)" = authored

gitfile_module="$nested_root/crystal/core/algorithms/searching"
mkdir -p "$gitfile_module"
: >"$nested_root/docs/core/algorithms/03_Searching.md"
printf 'gitdir: ../authored-git\n' >"$gitfile_module/.git"
run_nested "$nested_root" new crystal algorithms/searching
check 'new rejects a pre-existing gitfile' test "$rc" -eq 4
run_nested "$nested_root" -n scaffold crystal algorithms/searching
check 'scaffold preview rejects a pre-existing gitfile' test "$rc" -eq 4
check 'pre-existing gitfile is preserved' grep -qx 'gitdir: ../authored-git' "$gitfile_module/.git"
check 'pre-existing gitfile prevents scaffold writes' test ! -e "$gitfile_module/.gitignore"

cat >"$work/bin/crystal" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
[[ "$#" == 3 && "$1" == init && "$2" == lib ]] || exit 2
mkdir -p "$3/src" "$3/spec"
printf 'name: %s\n' "$3" >"$3/shard.yml"
printf 'generated source\n' >"$3/src/main.cr"
git -C "$3" init -q
if [[ "${CRYSTAL_GENERATE_AUTHORED:-0}" == 1 ]]; then
    git -C "$3" config user.name authored
fi
EOF
chmod +x "$work/bin/crystal"
new_module="$nested_root/crystal/core/algorithms/data_structures_basics"
mkdir -p "$new_module"
: >"$nested_root/docs/core/algorithms/06_Data_Structures_Basics.md"
run_nested "$nested_root" -n new crystal algorithms/data_structures_basics
check 'new preview with synthetic generator succeeds' test "$rc" -eq 0
check 'new preview reports generated Git cleanup' test "${out#*remove generated Git if safe}" != "$out"
check 'new preview does not run the generator' test ! -e "$new_module/shard.yml"
run_nested "$nested_root" new crystal algorithms/data_structures_basics
check 'new succeeds with a synthetic Git-generating tool' test "$rc" -eq 0
check 'new removes empty generated Git' test ! -e "$new_module/.git"
check 'new preserves generated sources' grep -qx 'generated source' "$new_module/src/main.cr"
run_nested "$nested_root" scaffold crystal algorithms/data_structures_basics
check 'scaffold succeeds after synthetic new' test "$rc" -eq 0

authored_module="$nested_root/crystal/core/algorithms/efficient_sort"
mkdir -p "$authored_module"
: >"$nested_root/docs/core/algorithms/01_Efficient_Sort.md"
CRYSTAL_GENERATE_AUTHORED=1 run_nested "$nested_root" new crystal algorithms/efficient_sort
check 'new rejects generated Git with authored configuration' test "$rc" -eq 4
check 'new explains authored Git configuration' test "${err#*unrecognized Git configuration}" != "$err"
check 'new preserves Git with authored configuration' test "$(git -C "$authored_module" config --local user.name)" = authored
check 'new preserves files generated alongside authored Git' grep -qx 'generated source' "$authored_module/src/main.cr"

export GLOT_ROOT="$work/ballerina"
ballerina_module="$GLOT_ROOT/ballerina/core/algorithms/naive_sort"
mkdir -p "$ballerina_module" "$GLOT_ROOT/docs/core/algorithms" "$GLOT_ROOT/glot"
cp -R -- "$work/tool/data" "$GLOT_ROOT/glot/"
printf '[submodule "ballerina"]\n\tpath = ballerina\n\turl = ../ballerina.git\n' >"$GLOT_ROOT/.gitmodules"
: >"$GLOT_ROOT/docs/core/algorithms/02_Naive_Sort.md"
cp -- "$GLOT_ROOT/glot/data/scaffold_templates/ballerina.main.bal" "$ballerina_module/main.bal"
run -n scaffold ballerina algorithms/naive_sort
check 'Ballerina scaffold preview succeeds' test "$rc" -eq 0
check 'Ballerina preview preserves main' test -f "$ballerina_module/main.bal"
check 'Ballerina preview does not create tests' test ! -e "$ballerina_module/tests"
run scaffold ballerina algorithms/naive_sort
check 'Ballerina scaffold succeeds' test "$rc" -eq 0
check 'Ballerina scaffold renames the main source' test ! -e "$ballerina_module/main.bal"
check 'Ballerina scaffold removes only the verified example' test -f "$ballerina_module/naive_sort.bal" -a ! -s "$ballerina_module/naive_sort.bal"
check 'Ballerina scaffold creates the empty test file' test -f "$ballerina_module/tests/lib_test.bal" -a ! -s "$ballerina_module/tests/lib_test.bal"
check 'Ballerina scaffold warns about empty suites' test "${err#*bal test puede devolver éxito sin casos}" != "$err"
printf 'public function custom() {}\n' >"$ballerina_module/naive_sort.bal"
printf '// authored tests\n' >"$ballerina_module/tests/lib_test.bal"
printf 'authored ignore\n' >"$ballerina_module/.gitignore"
run scaffold ballerina algorithms/naive_sort
check 'Ballerina scaffold rerun succeeds' test "$rc" -eq 0
check 'Ballerina rerun preserves authored source' grep -qx 'public function custom() {}' "$ballerina_module/naive_sort.bal"
check 'Ballerina rerun preserves authored tests' grep -qx '// authored tests' "$ballerina_module/tests/lib_test.bal"
check 'Ballerina rerun preserves authored gitignore' grep -qx 'authored ignore' "$ballerina_module/.gitignore"
printf 'authored main\n' >"$ballerina_module/main.bal"
run scaffold ballerina algorithms/naive_sort
check 'Ballerina rejects an ambiguous rename' test "$rc" -eq 4
check 'Ballerina explains the ambiguous rename' test "${err#*ambiguous rename}" != "$err"
check 'Ballerina preserves both conflicting sources' grep -qx 'authored main' "$ballerina_module/main.bal"
check 'Ballerina preserves the existing destination' grep -qx 'public function custom() {}' "$ballerina_module/naive_sort.bal"
rm -- "$ballerina_module/main.bal" "$ballerina_module/tests/lib_test.bal"
ln -s "$ballerina_module/naive_sort.bal" "$ballerina_module/tests/lib_test.bal"
run scaffold ballerina algorithms/naive_sort
check 'Ballerina rejects a test-file symlink' test "$rc" -eq 4
check 'Ballerina preserves the test symlink target' grep -qx 'public function custom() {}' "$ballerina_module/naive_sort.bal"

ballerina_missing="$GLOT_ROOT/ballerina/core/algorithms/data_structures_basics"
mkdir -p "$ballerina_missing"
: >"$GLOT_ROOT/docs/core/algorithms/06_Data_Structures_Basics.md"
run scaffold ballerina algorithms/data_structures_basics
check 'Ballerina rejects a missing source' test "$rc" -eq 4
check 'Ballerina missing source does not create tests' test ! -e "$ballerina_missing/tests"
printf 'authored main\n' >"$ballerina_missing/main.bal"
ln -s "$ballerina_module/naive_sort.bal" "$ballerina_missing/data_structures_basics.bal"
run scaffold ballerina algorithms/data_structures_basics
check 'Ballerina rejects a source destination symlink' test "$rc" -eq 4
check 'Ballerina preserves the source symlink target' grep -qx 'public function custom() {}' "$ballerina_module/naive_sort.bal"
check 'Ballerina preserves the original main after rejection' grep -qx 'authored main' "$ballerina_missing/main.bal"
rm -- "$ballerina_missing/data_structures_basics.bal"
run scaffold ballerina algorithms/data_structures_basics
check 'Ballerina accepts an authored main source' test "$rc" -eq 0
check 'Ballerina preserves authored main contents when renaming' grep -qx 'authored main' "$ballerina_missing/data_structures_basics.bal"

ballerina_symlink="$GLOT_ROOT/ballerina/core/algorithms/searching"
mkdir -p "$ballerina_symlink"
: >"$GLOT_ROOT/docs/core/algorithms/03_Searching.md"
ln -s "$ballerina_module/naive_sort.bal" "$ballerina_symlink/main.bal"
run scaffold ballerina algorithms/searching
check 'Ballerina rejects a main source symlink' test "$rc" -eq 4
check 'Ballerina preserves the main symlink target' grep -qx 'public function custom() {}' "$ballerina_module/naive_sort.bal"
check 'Ballerina leaves the source symlink intact' test -L "$ballerina_symlink/main.bal"

printf '[package]\nname = "data_structures_basics"\nversion = "0.1.0"\n' >"$ballerina_missing/Ballerina.toml"
mkdir -p "$ballerina_missing/target/report/previous"
printf '{"totalTests":1,"passed":1,"failed":0,"skipped":0}\n' \
    >"$ballerina_missing/target/report/previous/old_test_results.json"
cat >"$work/bin/bal" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
[[ "$#" == 4 && "$1" == test && "$2" == --offline && "$3" == --test-report &&
    "$4" == --test-report-dir=* ]] || exit 87
report_dir="${4#--test-report-dir=}"
printf 'synthetic bal output\n'
case "${FAKE_BAL_MODE:-}" in
    pass|process-failure) report='{"totalTests":1,"passed":1,"failed":0,"skipped":0}' ;;
    mixed) report='{"totalTests":2,"passed":1,"failed":0,"skipped":1}' ;;
    empty) report='{"totalTests":0,"passed":0,"failed":0,"skipped":0}' ;;
    skipped) report='{"totalTests":1,"passed":0,"failed":0,"skipped":1}' ;;
    failed) report='{"totalTests":1,"passed":0,"failed":1,"skipped":0}' ;;
    incomplete) report='{"totalTests":1}' ;;
    inconsistent) report='{"totalTests":2,"passed":1,"failed":0,"skipped":0}' ;;
    malformed) report='{invalid' ;;
    missing) exit 0 ;;
    multiple) report='{"totalTests":1,"passed":1,"failed":0,"skipped":0}'
        printf '%s\n' "$report" >"$report_dir/other_test_results.json" ;;
    *) exit 90 ;;
esac
printf '%s\n' "$report" >"$report_dir/current_test_results.json"
[[ "${FAKE_BAL_MODE:-}" != process-failure ]] || exit 9
EOF
chmod +x "$work/bin/bal"
for mode in pass mixed; do
    FAKE_BAL_MODE="$mode" run test ballerina algorithms/data_structures_basics
    check "Ballerina runner accepts $mode" test "$rc" -eq 0
    check "Ballerina runner preserves $mode output" test "${out#*synthetic bal output}" != "$out"
done
for mode in empty skipped failed incomplete inconsistent malformed missing multiple process-failure; do
    FAKE_BAL_MODE="$mode" run test ballerina algorithms/data_structures_basics
    check "Ballerina runner rejects $mode" test "$rc" -eq 4
done
check 'Ballerina runner preserves the old report' test -f "$ballerina_missing/target/report/previous/old_test_results.json"
FAKE_BAL_MODE=missing run test ballerina algorithms/data_structures_basics
check 'Ballerina runner rejects a missing current report despite an old passing report' test "$rc" -eq 4
check 'Ballerina runner explains the missing current report' test "${err#*missing or ambiguous Ballerina JSON test report}" != "$err"

fixture pointer
git -C "$GLOT_ROOT" add .gitmodules docs
git -C "$GLOT_ROOT" update-index --add --cacheinfo "160000,$(git -C "$GLOT_ROOT/php" rev-parse main),php"
git -C "$GLOT_ROOT" commit -qm base
run integrate
check 'pointer fixture integrates the sprint locally' test "$rc" -eq 0
git clone -q --bare "$GLOT_ROOT/php" "$work/pointer-origin.git"
git -C "$GLOT_ROOT/php" remote add origin "$work/pointer-origin.git"
run pointer php algorithms/efficient_sort extra
check 'pointer preserves the invalid-arguments exit code' test "$rc" -eq 2
check 'invalid pointer arguments do not attempt a fetch' test "${err#*integrated: git}" = "$err"
check 'invalid pointer arguments do not change the index' git -C "$GLOT_ROOT" diff --cached --quiet -- php
run -n pointer php algorithms/efficient_sort
check 'pointer preview succeeds' test "$rc" -eq 0
check 'pointer preview leaves the index unchanged' git -C "$GLOT_ROOT" diff --cached --quiet -- php
run pointer php algorithms/efficient_sort
check 'pointer stages the locally integrated commit' test "$rc" -eq 0
check 'staged pointer equals synthetic main' test "$(git -C "$GLOT_ROOT" rev-parse :php)" = "$(git -C "$GLOT_ROOT/php" rev-parse HEAD)"
run save 9 php algorithms/efficient_sort
check 'save 9 commits the synthetic pointer' test "$rc" -eq 0
check 'committed pointer equals synthetic main' test "$(git -C "$GLOT_ROOT" rev-parse HEAD:php)" = "$(git -C "$GLOT_ROOT/php" rev-parse HEAD)"
run pointer php algorithms/efficient_sort
check 'pointer is idempotent after save 9' test "$rc" -eq 0
check 'pointer reports no further changes' test "$out" = nothing

fixture finish
printf 'core.algorithms.efficient_sort pending 1/50 (Ada)\n' >"$GLOT_ROOT/docs/ROADMAP.md"
printf '# Cierre\n' >"$GLOT_ROOT/docs/ROADMAP_UPDATE_CHECKLIST.md"
printf '# module\n' >"$GLOT_ROOT/php/core/algorithms/efficient_sort/README.md"
printf '# phase\n' >"$GLOT_ROOT/php/core/algorithms/README.md"
git -C "$GLOT_ROOT/php" add core
git -C "$GLOT_ROOT/php" commit -qm 'synthetic documentation'
git -C "$GLOT_ROOT" add .gitmodules docs
git -C "$GLOT_ROOT" update-index --add --cacheinfo "160000,$(git -C "$GLOT_ROOT/php" rev-parse main),php"
git -C "$GLOT_ROOT" commit -qm base
run integrate
check 'finish fixture integrates the sprint locally' test "$rc" -eq 0
git clone -q --bare "$GLOT_ROOT/php" "$work/finish-origin.git"
git -C "$GLOT_ROOT/php" remote add origin "$work/finish-origin.git"
run set copilot-model haiku
check 'finish fixture saves a model preference' test "$rc" -eq 0
run set antigravity-model argon
check 'finish fixture saves an AGY preference' test "$rc" -eq 0
run set open-router-model qwen
check 'finish fixture saves an OpenRouter preference' test "$rc" -eq 0
STUB_TEST_EXIT=1 run evidence php algorithms/efficient_sort
check 'finish fixture records failing synthetic evidence' test "$rc" -eq 4
run finish php algorithms/efficient_sort
check 'finish stops on red evidence' test "$rc" -eq 4
check 'partial finish keeps the committed pointer' test "$(git -C "$GLOT_ROOT" rev-parse HEAD:php)" = "$(git -C "$GLOT_ROOT/php" rev-parse HEAD)"
run get lang
check 'partial finish preserves sprint state' test "$out" = php
run evidence php algorithms/efficient_sort
check 'finish fixture records green synthetic evidence' test "$rc" -eq 0
run finish php algorithms/efficient_sort
check 'finish resumes the synthetic monorepo cycle' test "$rc" -eq 0
check 'finish reports the OpenRouter preference is preserved' test "${err#*open-router-model}" != "$err"
check 'finish commits the integrated pointer' test "$(git -C "$GLOT_ROOT" rev-parse HEAD:php)" = "$(git -C "$GLOT_ROOT/php" rev-parse HEAD)"
check 'finish updates the synthetic roadmap' grep -q '2/50 (Ada, PHP)' "$GLOT_ROOT/docs/ROADMAP.md"
check 'finish commits the closure after the pointer' test "$(git -C "$GLOT_ROOT" log -2 --format=%s | tr '\n' '|')" = 'docs(roadmap): close algorithms/efficient_sort for php|chore(submodule): update php pointer|'
run get lang
check 'finish clears sprint state' test "$rc" -ne 0
run get copilot-model
check 'finish preserves the model preference' test "$out" = claude-haiku-5.5
run get antigravity-model
check 'finish preserves the AGY preference' test "$out" = argon
run get open-router-model
check 'finish preserves the OpenRouter preference' test "$out" = qwen
run help finish
check 'finish help mentions the OpenRouter preference' test "${out#*open-router-model}" != "$out"

export GLOT_ROOT="$work/cpp-runner"
mkdir -p "$GLOT_ROOT/docs/core/algorithms" "$GLOT_ROOT/cpp/core/algorithms/data_structures_basics" "$GLOT_ROOT/glot"
cp -R -- "$work/tool/data" "$GLOT_ROOT/glot/"
printf '[submodule "cpp"]\n\tpath = cpp\n\turl = ../cpp.git\n' >"$GLOT_ROOT/.gitmodules"
: >"$GLOT_ROOT/docs/core/algorithms/06_Data_Structures_Basics.md"
cat >"$work/bin/bazelisk" <<'EOF'
#!/usr/bin/env bash
[[ "$#" == 3 && "$1" == test && "$2" == --test_output=all && "$3" == //... ]] || exit 87
case "${CPP_FAKE_MODE:-}" in
    pass)
        printf '%s\n' '[==========] Running 1 test from 1 test suite.' \
            '[==========] 1 test from 1 test suite ran. (0 ms total)' '[  PASSED  ] 1 test.'
        ;;
    mixed)
        printf '%s\n' '[==========] Running 2 tests from 1 test suite.' \
            '[==========] 2 tests from 1 test suite ran. (0 ms total)' \
            '[  PASSED  ] 1 test.' '[  SKIPPED ] 1 test, listed below:'
        ;;
    multiple)
        printf '%s\n' '[==========] Running 1 test from 1 test suite.' \
            '[==========] 1 test from 1 test suite ran. (0 ms total)' '[  PASSED  ] 1 test.' \
            '[==========] Running 1 test from 1 test suite.' \
            '[==========] 1 test from 1 test suite ran. (0 ms total)' '[  PASSED  ] 1 test.'
        ;;
    empty)
        printf '%s\n' '[==========] Running 0 tests from 0 test suites.' \
            '[==========] 0 tests from 0 test suites ran. (0 ms total)' '[  PASSED  ] 0 tests.'
        ;;
    skipped)
        printf '%s\n' '[==========] Running 1 test from 1 test suite.' \
            '[==========] 1 test from 1 test suite ran. (0 ms total)' \
            '[  PASSED  ] 0 tests.' '[  SKIPPED ] 1 test, listed below:'
        ;;
    failed)
        printf '%s\n' '[==========] Running 1 test from 1 test suite.' \
            '[==========] 1 test from 1 test suite ran. (0 ms total)' \
            '[  PASSED  ] 0 tests.' '[  FAILED  ] 1 test, listed below:'
        ;;
    inconsistent)
        printf '%s\n' '[==========] Running 2 tests from 1 test suite.' \
            '[==========] 1 test from 1 test suite ran. (0 ms total)' '[  PASSED  ] 1 test.'
        ;;
    missing) printf '%s\n' 'Google Test summary missing' ;;
    process-failure) exit 9 ;;
    *) exit 90 ;;
esac
EOF
chmod +x "$work/bin/bazelisk"
for mode in pass mixed multiple; do
    CPP_FAKE_MODE="$mode" run test cpp algorithms/data_structures_basics
    check "C++ runner accepts $mode" test "$rc" -eq 0
done
for mode in empty skipped failed inconsistent missing process-failure; do
    CPP_FAKE_MODE="$mode" run test cpp algorithms/data_structures_basics
    check "C++ runner rejects $mode" test "$rc" -eq 4
done

export GLOT_INSTALL_DIR="$work/install" GLOT_INSTALL_BIN="$work/bin/glot"
export BASH_COMPLETION_DIR="$work/bash-completion" ZSH_COMPLETION_DIR="$work/zsh-completion"
run install
check 'isolated installation succeeds' test "$rc" -eq 0
check 'installed binary is linked in sandbox' test -L "$work/bin/glot"
check 'installed binary link points to the installed copy' test "$(readlink "$work/bin/glot")" = "$GLOT_INSTALL_DIR/glot.sh"
check 'installed binary runs' test "$("$work/bin/glot" version)" = "$("$tool" version)"
check 'sandbox HOME gets the shell block' test -f "$work/home/.bashrc"
check 'Bash completion is installed' test -r "$BASH_COMPLETION_DIR/glot"
check 'Zsh completion is installed' test -r "$ZSH_COMPLETION_DIR/_glot"
run install
check 'repeated installation succeeds' test "$rc" -eq 0
check 'repeated installation keeps one shell block' test "$(grep -c '# >>> glot (install) >>>' "$work/home/.bashrc")" -eq 1

mv "$work/tool" "$work/tool-moved"
rc=0
GLOT_ROOT="$work/cycle" env -u GLOT_DATA_DIR "$work/bin/glot" prompt docs-module php algorithms/naive_sort >"$work/stdout" 2>"$work/stderr" || rc=$?
out="$(cat "$work/stdout")"
err="$(cat "$work/stderr")"
check 'installed prompt works without the source tree or data override' test "$rc" -eq 0
check 'installed prompt includes the shared policy' test "${out#*# Política compartida de delegación}" != "$out"
check 'installed prompt includes the documentation outcome' test "${out#*Paso 7 completado: SÍ}" != "$out"
mv "$work/tool-moved" "$work/tool"

run uninstall
check 'isolated uninstall succeeds' test "$rc" -eq 0
check 'uninstall removes the sandbox link' test ! -e "$work/bin/glot"
check 'uninstall removes the installed copy' test ! -e "$GLOT_INSTALL_DIR"
check 'uninstall removes Bash completion' test ! -e "$BASH_COMPLETION_DIR/glot"
check 'uninstall removes Zsh completion' test ! -e "$ZSH_COMPLETION_DIR/_glot"
check 'uninstall removes the shell block' test "$(grep -c '# >>> glot (install) >>>' "$work/home/.bashrc" || true)" -eq 0
check 'uninstall preserves the source tree' test -f "$work/tool/glot.sh"

if [[ "${1:-}" == --self-test-failure ]]; then
    check 'intentional failure proves nonzero reporting' false
elif (($#)); then
    printf 'Unknown option: %s\n' "$1" >&2
    exit 2
fi
printf 'Groups: integration, artifact diagnostics, save handoff, documentation prompts, model routing, target validation, synthetic PHP scaffold/evidence/closure, nested Git safety, Ballerina scaffold and runner stubs, local pointer and finish, C++ runner stubs, installation.\n'
printf 'Skipped: full legacy harness (runs use and ask); use and ask (excluded by design); real delegates and network (no external services); language toolchains (stubbed or not covered).\n'
printf 'Results: %s passed, %s failed.\n' "$passed" "$failed"
((failed == 0))
