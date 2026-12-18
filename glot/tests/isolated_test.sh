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

export GLOT_INSTALL_DIR="$work/install" GLOT_INSTALL_BIN="$work/bin/glot"
export BASH_COMPLETION_DIR="$work/bash-completion" ZSH_COMPLETION_DIR="$work/zsh-completion"
run install
check 'isolated installation succeeds' test "$rc" -eq 0
check 'installed binary is linked in sandbox' test -L "$work/bin/glot"
check 'installed binary runs' test "$("$work/bin/glot" version)" = "$("$tool" version)"
check 'sandbox HOME gets the shell block' test -f "$work/home/.bashrc"

if [[ "${1:-}" == --self-test-failure ]]; then
    check 'intentional failure proves nonzero reporting' false
elif (($#)); then
    printf 'Unknown option: %s\n' "$1" >&2
    exit 2
fi
printf 'Groups: integration, artifact diagnostics, save handoff, documentation prompts, target validation, installation.\n'
printf 'Skipped: full legacy harness, use, ask, delegates, network and language toolchains.\n'
printf 'Results: %s passed, %s failed.\n' "$passed" "$failed"
((failed == 0))
