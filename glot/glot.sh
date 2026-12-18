#!/usr/bin/env bash
# glot 2.0.3 — el ciclo completo, en un archivo con dos modos: se **ejecuta** como
# programa y se **carga** con `source` (capa cargable de la L8), donde `glot` es una
# función de bash que hace el `cd` real de `use`. `install` deja la copia estable,
# el bloque del rc y el completado; `doctor` cierra el diagnóstico del entorno.
# Desde la v1.1.0 `new` ejecuta la **secuencia de inicialización** del lenguaje (pasos,
# directorio de trabajo y completado, en datos), el **contrato** tiene su propio paso
# (`4b`) con encargo versionado —la suite pasa a `4c`— y `doctor` informa de la deriva de
# datos de la copia instalada, no solo de la del script.
# Desde la v1.2.0 `ask` tiene **dos delegados con nombre** —`GLOT_DELEGATE_COP` y
# `GLOT_DELEGATE_AGY`, elegibles con `--delegate`— y resuelve `{root}` y `{module_dir}`
# dentro de su orden, que es del autor y nunca viaja en el repositorio.
# El paso `4a` deja el andamiaje arrancando sin casos; `4c` conecta los grupos y
# el runner del módulo, y `4d` construye y enlaza sin reescribirlo.
# Desde la v1.4.0 el **alcance de `verify`** está escrito: es *lint* idiomático (sintaxis y
# formato) y el **análisis estático de seguridad queda fuera**; los valores codificados
# para aprobar los casos (*hardcode*) los revisa `validate`.
# Desde la v1.4.1 `ask` imprime las **dos líneas de delegado** cuando no hay ninguno —y con
# `--delegate` solo la que falta—, en vez de dejar al autor con el nombre de la variable.
# Desde la v1.4.2 el **autocompletado completa esa opción y sus dos valores** (`--delegate
# copilot|antigravity`), que era lo que había que recordar de memoria.
# Desde la v1.5.0 el contrato se encarga como **`contract_stub`** —el paso `4b` entrega el
# contrato **y los esqueletos** de todas sus operaciones, para que la suite compile y enlace
# aunque el cuerpo sea del paso 5—, el paso de corrección alinea su opción con el resto del
# CLI (`--cause`, con `--causa` como alias) y el ciclo **dice lo que le toca al autor**:
# `save` avisa al confirmar el paso 7 o el 8 con la rama del sprint sin integrar, `pointer`
# frena si esa rama tiene commits que el `main` del submódulo no tiene —volver a `main` sin
# fusionar dejaba el módulo entero fuera del puntero, en silencio— y `close` exige que el
# gitlink apunte al commit integrado, porque el paso 8 se confirma dentro del submódulo y
# puede ir después.
# Desde la v1.6.0 el retrabajo se reparte por momento: `4e correct` corrige un artefacto
# **anterior** a la implementación, `5b fix` un defecto de comportamiento de la
# implementación y `5c refactor` un cambio de forma que no altera lo observable; los tres
# exigen `--cause`, que `save` toma de la opción o de la clave de estado `cause` que el
# propio encargo deja puesta. El **modelo se elige por rol** y viaja también para AGY
# (`models.tsv` gana la columna del delegado), con `--model`/`GLOT_MODEL` y
# `--effort`/`GLOT_EFFORT` como override de una corrida. El **cierre** tiene su verbo:
# `finish` prepara el puntero, lo confirma y registra el cierre en el monorepo, en la rama
# activa y sin abrir rama. Y las plantillas **solo mandan versionadas**: la fuente única es
# `glot/prompts/`.
# Desde la v1.6.1 la línea del delegado de AGY usa `--model` —el binario **no** define `-m`— y
# lleva el marcador `{model}`, así que el modelo lo elige el perfil y no el rc del autor; y la
# secuencia de `common-lisp` pasa a **`cl-project`**, el generador de la comunidad, con la
# homologación del andamiaje declarada en su nota de completado y medida en la guía.
# Desde la v1.6.2 el ciclo **te lleva donde toca**: `use` deja en la carpeta de la **fase**,
# `new` en la del **módulo**, y `save 7`/`save 8` en la **raíz del lenguaje** —la carpeta
# del módulo no existe en su `main`, así que integrar desde ahí deja un directorio sin
# contenido—; el listado de `save` ofrece los **once** pasos, también los del monorepo; el
# **modelo del delegado de AGY** se puede fijar por sprint con `glot set model <id>` (su CLI
# no expone los límites de horas o cuota, así que tiene que poder cambiarse a mitad de
# módulo); y `install` avisa en vez de recopiarse sobre sí mismo cuando se lanza desde la
# copia instalada. `glot finish` **limpia el estado del sprint** al terminar (salvo `model`),
# y el autocompletado y la ayuda ofrecen las **nueve** claves reservadas.
# Desde la v1.6.3 el **encargo deja de gastar créditos en rutas que no existen**: manda rutas
# **absolutas** —`root`, `spec`, `module_dir` y las citas de la plantilla que son relativas a
# la raíz del monorepo (`AGENTS.md`, `docs/…`, `glot/…`, `{lenguaje}/…`)—, porque el
# delegado las resolvía contra el submódulo y buscaba `{lenguaje}/docs/…`, que no existe; y el
# autocompletado aprende **`set`** (no se completaba nada) y, tras `set model`, los ids del
# modelo de **AGY**, que publica el verbo nuevo **`models`** con el catálogo de perfiles; y el
# **validador puede leer lo que tiene que revisar**: la invocación de reserva añade `--add-dir`
# con la raíz —la especificación, la plantilla y el acta viven fuera del submódulo— y un
# `GLOT_VALIDATOR` propio cita las rutas con `{root}`, `{module_dir}`, `{model}` y `{effort}`.
# Desde la v1.7.0 `ask` tiene un **tercer delegado**, `shellgpt` (ShellGPT, con la clave de
# OpenRouter en el entorno del autor y nunca en el repositorio), y el modelo deja de ser un
# id suelto para ser un **alias por delegado**: `glot set antigravity-model <gemini|sonnet>`
# y `glot set shell-gpt-model <default|qwen|gemini|kimi>`, con el mapa alias→id en
# `data/delegates.tsv` (de más barato a más caro) y el verbo `delegates` que lo publica para
# el autocompletado. Los ids de AGY se actualizan a los nombres nuevos —el esfuerzo va en el
# nombre: `gemini-3.8-flash-low`, `claude-sonnet-5-5-low`—, `finish` conserva las **dos**
# claves de modelo al limpiar el sprint (antes solo `model`) y `glot finish` entra en el
# autocompletado.
# Desde la v1.7.1 se **retira el delegado `shellgpt`** —ShellGPT no es agéntico y no puede
# escribir artefactos— y entra **`aider`** (Aider, agéntico y compatible con OpenRouter, con su
# clave también en el entorno del autor): `GLOT_DELEGATE_AIDER`, la clave de estado
# `aider-model` y el marcador nuevo **`{spec}`**, que la línea publicada usa para dar a Aider
# las fuentes por `--read` (plantilla, guía y especificación) sin copiar ninguna ruta.
# Desde la v1.7.2 se **retira el delegado `aider`** —Aider escribe artefactos pero **no
# ejecuta** comandos de shell (con `--yes-always` responde que no a los que propone el
# modelo)—, así que no puede cerrar los pasos con puerta: quedan `GLOT_DELEGATE_COP` y
# `GLOT_DELEGATE_AGY`, desaparecen `GLOT_DELEGATE_AIDER` y la clave `aider-model`, y el
# marcador `{spec}` se conserva para cualquier orden de delegado. El modelo `-` (alias
# `default`) se retira con él: ya no hay ningún delegado que pueda omitir `--model`.
# Desde la v1.7.3 el delegado de Copilot también acepta un **alias por sprint** —
# `glot set copilot-model <default|gemini|qwen|kimi>`, con sus filas en `data/delegates.tsv`—,
# que es la vía de los modelos de **OpenRouter**: el reparto por encargo queda en `terra` para el
# contrato y la suite, `sonnet` para la implementación y **OpenRouter** (`qwen/qwen3.7-plus` por
# defecto, esfuerzo `low`) para el andamiaje, la corrección y la documentación, con el **esfuerzo
# del perfil** viajando en la orden (`--reasoning-effort {effort}`). El alias **solo** sustituye a
# los modelos que ya son de OpenRouter —`terra` y `sonnet` no se tocan— y `ask`/`validate` apuntan
# el **proveedor propio** del CLI (`COPILOT_PROVIDER_BASE_URL`, si el autor no apunta a otro) solo
# cuando el id lleva `/`, sin tocar la clave, que es del autor.
# Desde la v1.7.4 `new` ejecuta el generador de **OCaml** desde la **fase** —`dune init proj`
# **crea** la carpeta del proyecto él mismo, como `cl-project`, `Pkg.generate` o `deps-new`—, así
# que deja de anidar `{module}/{module}/`; el dato marca ese paso como `phase`, la guía nombra los
# **cinco** generadores que crean la carpeta y el arnés fija ese conjunto.
# Desde la v1.7.5 el **verificador de Perl** compila todos los fuentes bajo `lib/` —`.pl` y `.pm`,
# con `-Ilib`—, que es donde vive el código de los cuatro módulos: la fila del catálogo seguía
# apuntando a `src/{module}.pl`, así que el acta de `evidence` salía en rojo con
# `Can't open perl script` aunque la suite pasara.
# Desde la v1.7.6 el andamiaje de **Perl** deja de ser `module-starter` —generaba `Makefile.PL`,
# `lib/{module}.pm` y `t/`, que no es el layout homologado—: los cuatro módulos se crean a mano
# con `mkdir -p lib test`, así que la fila del catálogo pasa a `manual`, el paso único sale de
# `init_sequences.tsv` y la guía lo lee de la tabla maestra.
# Desde la v1.7.7 el **layout de R es el de un paquete** —`DESCRIPTION`, `NAMESPACE`, el código en
# `R/` y las suites en `tests/testthat/`, con `make test` como runner—, que es el de los cuatro
# módulos homologados: la fila del catálogo deja de apuntar a `src/` y a `test/run_tests.R`, y el
# verificador analiza los fuentes de `R/`.
# Desde la v1.7.8 el estándar de **Racket** es `raco new library {module}` (el layout lib/test/doc
# de la comunidad) con su render portátil y sus borrados, y el runner pasa a `raco test -x .`: el
# anterior (`racket test/run_tests.rkt`) no existía en los dos módulos de un solo archivo y, en los
# tres que sí lo tienen, **salía con código 0 aunque la suite fallara** —falso verde en
# `test`/`evidence`—, mientras `raco test` sale con 1, cuenta los casos y corre sin enlazar paquetes.
#
# Versión viva del script: las versiones cerradas se archivan en versions/.
# No asume rutas del usuario: el script se localiza con BASH_SOURCE y la raíz del
# monorepo se resuelve con GLOT_ROOT, el superproyecto o la raíz de git.
# El estado vive fuera del repositorio (XDG) y se puede redirigir con GLOT_STATE_FILE.
#
# Uso / Usage:
#   ./glot/glot.sh help
#   ./glot/glot.sh doctor
#   ./glot/glot.sh langs
#   ./glot/glot.sh modules algorithms
#   ./glot/glot.sh progress
#   ./glot/glot.sh use php algorithms/naive_sort
#   ./glot/glot.sh new
#   ./glot/glot.sh save 4a
#   ./glot/glot.sh test php algorithms/naive_sort
#   ./glot/glot.sh verify php algorithms/naive_sort
#   ./glot/glot.sh evidence php algorithms/naive_sort
#   ./glot/glot.sh close php algorithms/naive_sort
#   ./glot/glot.sh validate php algorithms/naive_sort
#   ./glot/glot.sh prompt scaffold php algorithms/naive_sort
#   ./glot/glot.sh prompt contract_stub php algorithms/naive_sort
#   GLOT_DELEGATE_COP=cat ./glot/glot.sh ask --delegate copilot contract php algorithms/naive_sort
#   ./glot/glot.sh delegates
#   ./glot/glot.sh set antigravity-model gemini
#   ./glot/glot.sh set copilot-model default
#   ./glot/glot.sh set lang php
#   ./glot/glot.sh get lang
#   ./glot/glot.sh list
#   ./glot/glot.sh unset lang

# Las opciones del shell **no** se tocan aquí (regla 13 del contrato): se fijan en la
# rama de ejecución, al final del archivo, porque cargado con `source` este script no
# puede tocar las del usuario. Toda la lógica vive en funciones que salen con `return`.
#
# Shell options are **not** touched here (contract rule 13): they are set in the
# execution branch at the end of the file, because when loaded with `source` this
# script must not change the user's ones. All the logic lives in functions using
# `return`.

GLOT_VERSION="2.2.0-dev"

# Contrato L0: stdout solo dato, stderr solo diagnóstico.
# Códigos: 0 correcto · 1 error de entorno · 2 uso incorrecto · 3 estado ilegible
# · 4 lo ejecutado falló (la suite en rojo, el verificador con hallazgos o el
#   inicializador sin poder crear el esqueleto).

_glot_error() { printf 'glot: error: %s\n' "$*" >&2; }
_glot_warn() { printf 'glot: aviso / warning: %s\n' "$*" >&2; }

_glot_quiet=0
_glot_dry_run=0
_glot_info() { ((_glot_quiet)) || printf '%s\n' "$*" >&2; }

# _glot_script_dir — carpeta real del propio script, sin rutas del usuario.
_glot_script_dir() {
    local path="${BASH_SOURCE[0]}"
    while [[ -L "$path" ]]; do
        path="$(readlink -- "$path")"
    done
    (cd -- "$(dirname -- "$path")" && pwd -P)
}
GLOT_SCRIPT_DIR="$(_glot_script_dir)"

# _glot_repo_root — raíz del monorepo: GLOT_ROOT > superproyecto > raíz git.
_glot_repo_root() {
    local root=""
    local current=""
    local parent=""
    local super=""

    if [[ -n "${GLOT_ROOT:-}" ]]; then
        printf '%s\n' "$GLOT_ROOT"
        return 0
    fi

    root="$(git rev-parse --show-toplevel 2>/dev/null || true)"
    current="$root"
    while [[ -n "$current" ]]; do
        super="$(git -C "$current" rev-parse --show-superproject-working-tree 2>/dev/null || true)"
        if [[ -n "$super" ]]; then
            printf '%s\n' "$super"
            return 0
        fi
        parent="$(git -C "$current/.." rev-parse --show-toplevel 2>/dev/null || true)"
        [[ -n "$parent" && "$parent" != "$current" ]] || break
        current="$parent"
    done

    [[ -n "$root" ]] || return 1
    printf '%s\n' "$root"
}

_glot_model_options_list() {
    local file=""
    file="$(_glot_models_file)" || return 1
    file="${file%/*}/model_options.tsv"
    if [[ ! -r "$file" ]]; then _glot_error 'falta model_options.tsv / missing model_options.tsv'; return 1; fi
    if ! awk -F'\t' '
        NR==1 {if ($0!="route\tmodel\trequests\tefforts\tmax_prompt_tokens\tmax_output_tokens\tdefault_effort") bad=1; next}
        {
            if (NF!=7 || $1 !~ /^(agy|copilot|open-router)$/ || $2=="" || seen[$1 FS $2]++) bad=1
            n=split($3, a, ",")
            for (i=1;i<=n;i++)
                if (a[i] !~ /^(scaffold|correct|validate|docs-module|docs-language|contract_stub|build|suite|implement|fix|refactor)$/) bad=1
            n=split($4, a, ",")
            for (i=1;i<=n;i++) if (a[i] !~ /^(low|medium|high|-)$/) bad=1
            if ($7!="-" && (index("," $4 ",", "," $7 ",")==0 || $7 !~ /^(low|medium|high)$/)) bad=1
            if ($1=="open-router") {
                if ($5 !~ /^[1-9][0-9]*$/ || $6 !~ /^[1-9][0-9]*$/) bad=1
            } else if ($5!="-" || $6!="-") bad=1
        }
        END {exit bad || NR<2}
    ' "$file"; then
        _glot_error 'adaptadores de modelo inválidos / invalid model adapters: model_options.tsv'
        return 1
    fi
    tail -n +2 -- "$file"
}

_glot_model_resolve() {
    local route="$1" name="$2" override="${3:-}" effort_override="${4:-}"
    local template="" profile="" pname="" native="" logical_effort="" credits="" tier="" requests="" agy=""
    local key="" selected="" state="" rc=0 file="" row="" allowed="" levels="" prompt_limit="" output_limit="" adapter_effort=""
    local options_route="" model="" native_catalog="" v=""

    template="$(_glot_prompt_file "$name")" || return 1
    profile="$(_glot_prompt_profile "$template")" || return $?
    IFS=$'\t' read -r pname native logical_effort credits tier requests agy <<<"$profile"
    case "$route" in
        agy)
            options_route=agy; key=antigravity-model
            selected="${override:-${GLOT_MODEL_AGY:-}}"; model="$agy"
            ;;
        cop)
            options_route=copilot; key=copilot-model
            selected="${override:-${GLOT_MODEL_COP:-${GLOT_MODEL:-}}}"; model="$native"
            ;;
        open-router)
            options_route=open-router; key=open-router-model
            selected="${override:-${GLOT_MODEL_OR:-}}"
            if [[ "$pname" == economy ]]; then model=deepseek/deepseek-v4.1-flash-1017; else model="-"; fi
            ;;
        *) _glot_error "ruta desconocida / unknown route: $route"; return 2 ;;
    esac
    if [[ -z "$selected" ]]; then
        state="$(_glot_state_get "$key")" || rc=$?
        if ((rc != 0 && rc != 1)); then
            _glot_error "estado de modelo ilegible / unreadable model state: $key"
            return 3
        fi
        selected="$state"
        if [[ "$route" == cop && "$selected" == @(default|gemini|kimi|qwen) ]]; then
            _glot_error 'alias Copilot heredado ambiguo / ambiguous legacy Copilot alias'
            _glot_info 'elige ruta y vuelve a ejecutar set copilot-model o set open-router-model / choose the route and set its model again'
            return 2
        fi
    fi
    if [[ -n "$selected" ]]; then
        model="$(_glot_delegate_model "$options_route" "$selected")" || {
            _glot_error "modelo desconocido en la ruta / unknown route model: $options_route $selected"
            if [[ "$route" == cop && "$selected" == @(qwen|gemini|kimi|default) ]]; then
                _glot_info 'los alias BYOK antiguos ahora se eligen con --delegate open-router y open-router-model / select legacy BYOK aliases explicitly on open-router'
            fi
            return 2
        }
    fi
    if [[ "$model" == "-" || -z "$model" ]]; then
        _glot_error "sin asociación de modelo / no model binding: $options_route $name"
        return 1
    fi
    file="$(_glot_model_options_list)" || return $?
    row="$(awk -F'\t' -v r="$options_route" -v m="$model" '$1==r && $2==m {print; exit}' <<<"$file")"
    if [[ -z "$row" ]]; then _glot_error "modelo sin adaptador / model without adapter: $model"; return 1; fi
    IFS=$'\t' read -r v model allowed levels prompt_limit output_limit adapter_effort <<<"$row"
    if [[ ",$allowed," != *",$name,"* ]]; then
        _glot_error "override fuera de categoría / override outside category: $options_route $model $name"
        return 2
    fi
    if [[ "$adapter_effort" != "-" ]]; then logical_effort="$adapter_effort"; fi
    logical_effort="${effort_override:-${GLOT_EFFORT:-$logical_effort}}"
    if [[ "$levels" == "-" ]]; then
        if [[ -n "$effort_override" || -n "${GLOT_EFFORT:-}" ]]; then
            _glot_error "el modelo no admite effort / model does not support effort: $model"
            return 2
        fi
        logical_effort="-"
        _glot_info "sin control effort verificado / no verified effort control: $model"
    elif [[ ",$levels," != *",$logical_effort,"* ]]; then
        _glot_error "esfuerzo incompatible / incompatible effort: $model $logical_effort"
        return 2
    fi
    export GLOT_DELEGATE_REASONING_ARGS=""
    if [[ "$logical_effort" != "-" ]]; then
        if [[ "$route" == agy ]]; then
            model="${model%-low}-$logical_effort"
            GLOT_DELEGATE_REASONING_ARGS="--effort $logical_effort"
        else
            GLOT_DELEGATE_REASONING_ARGS="--reasoning-effort $logical_effort"
        fi
    fi
    if [[ "$route" == agy ]]; then
        native_catalog="$(agy models)" || {
            _glot_error 'no se pudo consultar el catálogo AGY / could not query AGY catalogue'; return 1;
        }
        if ! awk '{print $1}' <<<"$native_catalog" | grep -qxF -- "$model"; then
            _glot_error "modelo AGY pendiente de disponibilidad / AGY model awaiting availability: $model"
            return 1
        fi
    fi
    if [[ "$route" == open-router ]]; then
        if [[ -n "${COPILOT_PROVIDER_BASE_URL:-}" && "$COPILOT_PROVIDER_BASE_URL" != https://openrouter.ai/api/v1 ]]; then
            _glot_error 'endpoint BYOK incompatible con open-router / BYOK endpoint conflicts with open-router'
            return 2
        fi
        if [[ -n "${COPILOT_PROVIDER_TYPE:-}${COPILOT_PROVIDER_WIRE_API:-}${COPILOT_PROVIDER_TRANSPORT:-}${COPILOT_PROVIDER_MODEL_ID:-}${COPILOT_PROVIDER_WIRE_MODEL:-}${COPILOT_PROVIDER_MAX_PROMPT_TOKENS:-}${COPILOT_PROVIDER_MAX_OUTPUT_TOKENS:-}${COPILOT_PROVIDERS_CONFIG:-}" ]]; then
            _glot_error 'configuración BYOK heredada incompatible / conflicting inherited BYOK settings'
            return 2
        fi
        export COPILOT_PROVIDER_BASE_URL=https://openrouter.ai/api/v1
        export COPILOT_PROVIDER_TYPE=openai COPILOT_PROVIDER_WIRE_API=completions COPILOT_PROVIDER_TRANSPORT=http
        export COPILOT_PROVIDER_MODEL_ID="$model" COPILOT_PROVIDER_WIRE_MODEL="$model"
        export COPILOT_PROVIDER_MAX_PROMPT_TOKENS="$prompt_limit" COPILOT_PROVIDER_MAX_OUTPUT_TOKENS="$output_limit"
        if [[ -z "${COPILOT_PROVIDER_API_KEY:-}" && -z "${COPILOT_PROVIDER_BEARER_TOKEN:-}" && -z "${COPILOT_PROVIDER_API_KEY_COMMAND:-}" && $_glot_dry_run == 0 ]]; then
            _glot_error 'OpenRouter sin credenciales externas / OpenRouter requires external credentials'
            return 1
        fi
        credits="-"
    else
        while IFS= read -r v; do unset "$v"; done < <(compgen -A variable COPILOT_PROVIDER_)
        unset COPILOT_PROVIDERS_CONFIG COPILOT_AUTO_TIER
        if [[ "$route" == agy ]]; then
            unset COPILOT_MODEL COPILOT_AUTO_TIER
            credits="-"
        fi
    fi
    if [[ "$route" != agy ]]; then export COPILOT_MODEL="$model"; fi
    export GLOT_DELEGATE_MODEL="$model" GLOT_DELEGATE_EFFORT="$logical_effort"
    export GLOT_DELEGATE_PROFILE="$pname" GLOT_DELEGATE_CREDITS="$credits" GLOT_DELEGATE_ROUTE="$route"
    return 0
}

# --- almacén de estado (L1) --------------------------------------------------

# _glot_state_dir — directorio del estado: GLOT_STATE_DIR > XDG_STATE_HOME > ~/.local/state.
# Si no hay ninguna de las tres fuentes (HOME sin definir, contexto de cron o
# systemd), falla con un mensaje propio en vez de abortar por `set -u`.
_glot_state_dir() {
    local base=""

    base="${GLOT_STATE_DIR:-${XDG_STATE_HOME:-}}"
    if [[ -z "$base" ]]; then
        if [[ -z "${HOME:-}" ]]; then
            _glot_error 'sin HOME ni XDG_STATE_HOME: define GLOT_STATE_DIR / no HOME or XDG_STATE_HOME: set GLOT_STATE_DIR'
            return 1
        fi
        base="$HOME/.local/state"
    fi

    printf '%s\n' "$base/glot"
}

# _glot_state_slug <texto> — nombre de fichero seguro: letras, dígitos, punto, guion y guion
# bajo; el resto se sustituye. Se recorta para que una carpeta con nombre absurdo no genere
# un fichero absurdo.
_glot_state_slug() {
    local text="$1"

    text="${text//[^A-Za-z0-9._-]/_}"
    printf '%s\n' "${text:0:40}"
}

# _glot_state_key <raíz> — sufijo estable y corto que identifica esa raíz. `cksum` es POSIX
# y está en cualquier coreutils, así que no hace falta sumar una dependencia.
_glot_state_key() {
    printf '%s' "$1" | cksum | awk '{printf "%08d", $1}'
}

# _glot_state_legacy_notice <dir> — el `state` global de las versiones anteriores **no se
# migra**: se avisa una vez (con centinela) y se deja quieto, para que nadie pierda sin
# darse cuenta el sprint que tuviera ahí.
_glot_state_legacy_notice() {
    local dir="$1"
    local sentinel="$dir/.legacy-warned"

    [[ -s "$dir/state" ]] || return 0
    [[ -e "$sentinel" ]] && return 0

    _glot_warn "hay un estado global de versiones anteriores que no se migra / there is a global state from earlier versions that is not migrated: $dir/state"
    _glot_info 'el sprint ahora vive por raíz de monorepo / the sprint now lives per monorepo root: glot path'
    touch -- "$sentinel" 2>/dev/null || true
    return 0
}

# _glot_state_file — archivo del estado del sprint, en este orden (v1.0.0):
#   1. `GLOT_STATE_FILE`, que manda siempre (así se aísla en pruebas y en herramientas);
#   2. **por raíz de monorepo**: `<state_dir>/state.<clave>-<nombre de la raíz>`, porque dos
#      monorepos no pueden compartir `lang/phase/module`;
#   3. sin raíz (fuera de un repositorio), el fichero global `<state_dir>/state`, que es
#      donde vivía el sprint antes de esta versión.
_glot_state_file() {
    local dir=""
    local root=""

    if [[ -n "${GLOT_STATE_FILE:-}" ]]; then
        printf '%s\n' "$GLOT_STATE_FILE"
        return 0
    fi

    dir="$(_glot_state_dir)" || return 1

    root="$(_glot_repo_root 2>/dev/null || true)"
    if [[ -z "$root" ]]; then
        printf '%s\n' "$dir/state"
        _glot_state_legacy_notice "$dir"
        return 0
    fi

    printf '%s/state.%s-%s\n' "$dir" "$(_glot_state_key "$root")" "$(_glot_state_slug "$(basename -- "$root")")"
    _glot_state_legacy_notice "$dir"
}

# _glot_key_valid — las claves solo admiten letras, dígitos, punto, guion y guion bajo.
_glot_key_valid() {
    [[ "$1" =~ ^[A-Za-z0-9_.-]+$ ]]
}

# _glot_value_valid — un valor no puede traer saltos de línea: partiría el archivo.
_glot_value_valid() {
    [[ "$1" != *$'\n'* && "$1" != *$'\r'* ]]
}

# _glot_state_get <clave> — imprime el valor; 1 si la clave no existe.
_glot_state_get() {
    local key="$1"
    local file=""
    local line=""

    file="$(_glot_state_file)" || return 3
    [[ -r "$file" ]] || return 1

    while IFS= read -r line || [[ -n "$line" ]]; do
        [[ -z "$line" ]] && continue
        if [[ "$line" == "$key"=* ]]; then
            printf '%s\n' "${line#"$key"=}"
            return 0
        fi
    done <"$file"

    return 1
}

# _glot_state_list — imprime el estado como clave=valor, ordenado por clave.
_glot_state_list() {
    local file=""
    local line=""

    file="$(_glot_state_file)" || return 3
    [[ -r "$file" ]] || return 0

    while IFS= read -r line || [[ -n "$line" ]]; do
        [[ -z "$line" ]] && continue
        printf '%s\n' "$line"
    done <"$file" | LC_ALL=C sort -t= -k1,1
}

# _glot_state_keys — imprime solo las claves, ordenadas.
_glot_state_keys() {
    local line=""

    while IFS= read -r line; do
        [[ -z "$line" ]] && continue
        printf '%s\n' "${line%%=*}"
    done < <(_glot_state_list)
}

# _glot_state_rewrite set|unset <clave> [valor] — reescribe el archivo del estado
# con la clave actualizada o eliminada. Escritura atómica (temporal + mv) bajo un
# lock (flock) para que dos terminales no se pisen, y permisos 600/700.
_glot_state_rewrite() {
    local mode="$1"
    local key="$2"
    local value="${3:-}"
    local file=""
    local dir=""
    local rc=0

    file="$(_glot_state_file)" || return 3
    dir="$(dirname -- "$file")"

    if ! mkdir -p -- "$dir"; then
        _glot_error "no se pudo crear el directorio del estado / cannot create state directory: $dir"
        return 3
    fi
    chmod 700 -- "$dir" 2>/dev/null || true

    (
        flock 9 || exit 3

        local tmp=""
        local line=""
        local found=0

        tmp="$(mktemp --tmpdir="$dir" state.XXXXXX)" || exit 3

        if [[ -r "$file" ]]; then
            while IFS= read -r line || [[ -n "$line" ]]; do
                [[ -z "$line" ]] && continue
                if [[ "$line" == "$key"=* ]]; then
                    if [[ "$mode" == "set" ]]; then
                        printf '%s=%s\n' "$key" "$value" >>"$tmp"
                    fi
                    found=1
                else
                    printf '%s\n' "$line" >>"$tmp"
                fi
            done <"$file"
        fi

        if ((found == 0)) && [[ "$mode" == "set" ]]; then
            printf '%s=%s\n' "$key" "$value" >>"$tmp"
        fi

        chmod 600 -- "$tmp" 2>/dev/null || true

        if ! mv -f -- "$tmp" "$file"; then
            rm -f -- "$tmp"
            exit 3
        fi
    ) 9>"$file.lock" || rc=$?

    if ((rc != 0)); then
        _glot_error "no se pudo escribir el estado / cannot write state: $file"
        return 3
    fi

    return 0
}

_glot_hint() { printf 'glot: prueba / try: glot help\n' >&2; }

# --- verbos ------------------------------------------------------------------

_glot_cmd_version() {
    printf 'glot %s\n' "$GLOT_VERSION"
}

_glot_cmd_greet() {
    local name="${1:-}"

    if [[ -z "$name" ]]; then
        if [[ -t 0 ]]; then
            _glot_error 'falta el nombre / missing name (glot greet <nombre>)'
            return 2
        fi
        IFS= read -r name || true
    fi

    name="${name%$'\r'}"

    if [[ -z "$name" ]]; then
        _glot_error 'falta el nombre / missing name (glot greet <nombre>)'
        return 2
    fi

    printf 'Hello, %s!\n' "$name"
}

_glot_cmd_doctor() {
    local status=0
    local root=""
    local state_dir=""
    local state_file=""
    _glot_info 'glot doctor — diagnóstico / diagnostics'

    printf 'version: %s\n' "$GLOT_VERSION"
    printf 'script_dir: %s\n' "$GLOT_SCRIPT_DIR"
    printf 'bash: %s\n' "$BASH_VERSION"

    if ((BASH_VERSINFO[0] < 4)); then
        printf 'bash_ok: no (se requiere bash 4 o superior / bash 4+ required)\n'
        status=1
    else
        printf 'bash_ok: yes\n'
    fi

    if command -v git >/dev/null 2>&1; then
        printf 'git: %s\n' "$(git --version)"
    else
        printf 'git: (no encontrado / not found)\n'
        status=1
    fi

    local tool=""
    for tool in flock mktemp sort awk cat cksum; do
        if command -v "$tool" >/dev/null 2>&1; then
            printf '%s: %s\n' "$tool" "$(command -v "$tool")"
        else
            printf '%s: (no encontrado / not found)\n' "$tool"
            status=1
        fi
    done

    if root="$(_glot_repo_root)"; then
        printf 'root: %s\n' "$root"
    else
        printf 'root: (no detectado / not detected)\n'
        _glot_warn 'define GLOT_ROOT o ejecuta dentro del monorepo / set GLOT_ROOT or run inside the monorepo'
        status=1
    fi

    if state_dir="$(_glot_state_dir)"; then
        if [[ -d "$state_dir" ]]; then
            printf 'state_dir: %s (existe / exists)\n' "$state_dir"
        else
            printf 'state_dir: %s (aún no existe / not created yet)\n' "$state_dir"
        fi
    else
        printf 'state_dir: (no resoluble / unresolvable)\n'
        status=1
    fi

    # El sprint vive por raíz de monorepo (v1.0.0): se dice con qué raíz se resolvió y, si
    # sigue ahí el fichero global de antes, que no se migra.
    if [[ -n "$root" ]]; then
        printf 'state_root: %s\n' "$root"
    else
        printf 'state_root: - (fuera de un monorepo / outside a monorepo)\n'
    fi
    if [[ -n "$state_dir" && -s "$state_dir/state" ]]; then
        printf 'state_legacy: %s (no se migra / not migrated)\n' "$state_dir/state"
    fi

    if state_file="$(_glot_state_file)"; then
        printf 'state_file: %s\n' "$state_file"
        if [[ -f "$state_file" ]]; then
            if [[ -r "$state_file" ]]; then
                printf 'state_file_ok: yes (%s claves / keys)\n' "$(_glot_state_keys | wc -l | tr -d ' ')"
            else
                printf 'state_file_ok: no (ilegible / unreadable)\n'
                status=1
            fi
        else
            printf 'state_file_ok: no (todavía sin crear / not created yet)\n'
        fi
    else
        printf 'state_file: (no resoluble / unresolvable)\n'
        status=1
    fi

    local registered=0
    local covered=0
    local verifiers=0
    local runnable=0
    local commits=""
    local prompts=""
    local data=""
    if root="$(_glot_repo_root)"; then
        registered="$(_glot_langs | wc -l | tr -d ' ')"
        if data="$(_glot_data_file)"; then
            printf 'data_file: %s\n' "$data"
            covered="$(awk -F'\t' 'END {print NR}' "$data")"
            printf 'native_commands: %s de / of %s\n' "$covered" "$registered"
            verifiers="$(awk -F'\t' '$4 != "-"' "$data" | wc -l | tr -d ' ')"
            printf 'verify_commands: %s de / of %s\n' "$verifiers" "$registered"
            runnable="$(awk -F'\t' '$2 == "tool" || $2 == "manual"' "$data" | wc -l | tr -d ' ')"
            printf 'new_commands: %s de / of %s\n' "$runnable" "$registered"
            if ((covered != registered)); then
                _glot_warn 'el catálogo de datos no cubre los lenguajes registrados / the data catalogue does not cover the registered languages'
                status=1
            fi
        else
            printf 'data_file: (no encontrado / not found)\n'
            status=1
        fi

        if commits="$(_glot_commits_file)"; then
            printf 'commits_file: %s\n' "$commits"
            printf 'commit_steps: %s de / of which %s son del submódulo / are submodule ones\n' \
                "$(_glot_commits_list | wc -l | tr -d ' ')" \
                "$(_glot_commits_list | awk -F'\t' '$3 == "submodule"' | wc -l | tr -d ' ')"
        else
            printf 'commits_file: (no encontrado / not found)\n'
            status=1
        fi

        if prompts="$(_glot_prompts_dir)"; then
            printf 'prompts: %s\n' "$prompts"
            printf 'prompts_ok: %s encargos / requests\n' "$(_glot_prompts_list | wc -l | tr -d ' ')"
        else
            printf 'prompts: (no encontrado / not found)\n'
            status=1
        fi

        # Perfiles de modelo (L6.5): la cobertura se mide como en `verify_commands` —
        # encargos con un `model:` que el catálogo reconoce — y, si el CLI está, se
        # comprueba que los modelos del catálogo siguen en la lista del CLI instalado:
        # así una fila vieja se ve antes de usar el perfil, no cuando ya se usó.
        if models="$(_glot_models_file)"; then
            printf 'models_file: %s\n' "$models"
            local profile_templates=0
            local model_rows=0
            local model_total=0
            local prompts_dir=""
            local template=""
            local model=""
            local cli_models=""
            prompts_dir="$(_glot_prompts_dir || true)"
            for template in "$prompts_dir"/*.prompt.md; do
                [[ -e "$template" ]] || continue
                if _glot_prompt_profile "$template" >/dev/null 2>&1; then
                    profile_templates=$((profile_templates + 1))
                fi
            done
            printf 'model_profiles: %s de / of %s encargos con perfil / requests with a profile\n' \
                "$profile_templates" "$(_glot_prompts_list | wc -l | tr -d ' ')"
            if command -v copilot >/dev/null 2>&1; then
                cli_models="$(copilot help config 2>/dev/null || true)"
                model_total=0
                while IFS= read -r model; do
                    [[ -z "$model" ]] && continue
                    # Los modelos de OpenRouter (llevan `/`) no están en el catálogo del CLI: se
                    # sirven por el proveedor propio, así que ni se buscan ni se cuentan aquí.
                    [[ "$model" == */* ]] && continue
                    model_total=$((model_total + 1))
                    if [[ "$cli_models" == *"\"$model\""* ]]; then
                        model_rows=$((model_rows + 1))
                    fi
                done < <(_glot_models_list | cut -f2)
                printf 'model_available: %s de / of %s en el CLI / in the CLI\n' \
                    "$model_rows" "$model_total"
            else
                printf 'model_available: (sin Copilot CLI / no Copilot CLI)\n'
            fi
            # La columna del delegado (campo 7) es la de AGY: aquí se comprueba contra su
            # propio catálogo, porque los ids no son los mismos que los de Copilot.
            if command -v agy >/dev/null 2>&1; then
                local agy_models=""
                local agy_rows=0
                agy_models="$(agy models 2>/dev/null || true)"
                while IFS= read -r model; do
                    [[ -z "$model" || "$model" == "-" ]] && continue
                    if printf '%s\n' "$agy_models" | awk '{print $1}' | grep -qxF -- "$model"; then
                        agy_rows=$((agy_rows + 1))
                    fi
                done < <(_glot_models_list | cut -f7)
                printf 'model_available_agy: %s de / of %s en AGY / in AGY\n' \
                    "$agy_rows" "$(_glot_models_list | wc -l | tr -d ' ')"
            else
                printf 'model_available_agy: (sin agy / no agy)\n'
            fi
            # El modelo del delegado se puede fijar por sprint con `glot set
            # antigravity-model <alias>` (AGY) y `glot set copilot-model <alias>` (Copilot, que es
            # la vía de los modelos de OpenRouter): es lo que permite cambiarlo a mitad de
            # módulo cuando se agotan los límites, que el CLI de AGY no expone. El del perfil
            # manda cuando no hay nada fijado.
            printf 'antigravity_model_state: %s\n' "$(_glot_state_get antigravity-model 2>/dev/null || printf '(del perfil / from the profile)')"
            printf 'copilot_model_state: %s\n' "$(_glot_state_get copilot-model 2>/dev/null || printf '(del perfil / from the profile)')"
            printf 'open_router_model_state: %s\n' "$(_glot_state_get open-router-model 2>/dev/null || printf '(del perfil / from the profile)')"
        else
            printf 'models_file: (no encontrado / not found)\n'
            status=1
        fi

        # Alias de modelo por delegado (`data/delegates.tsv`): es lo que aceptan `glot set
        # antigravity-model` y `glot set copilot-model` y lo que completa el autocompletado. Los
        # ids de AGY se comprueban contra `agy models`; los de Copilot pueden ser ids de
        # OpenRouter, que no están en el catálogo del CLI, así que no se comprueban.
        if delegates="$(_glot_delegates_file)"; then
            printf 'delegates_file: %s\n' "$delegates"
            printf 'delegate_aliases: %s alias / aliases (%s de AGY, %s de Copilot, %s de OpenRouter)\n' \
                "$(_glot_delegates_list | wc -l | tr -d ' ')" \
                "$(_glot_delegates_list agy | wc -l | tr -d ' ')" \
                "$(_glot_delegates_list copilot | wc -l | tr -d ' ')" \
                "$(_glot_delegates_list open-router | wc -l | tr -d ' ')"
            local adapters=""
            if adapters="$(_glot_model_options_list)"; then
                printf 'model_options: %s adapters\n' "$(printf '%s\n' "$adapters" | wc -l | tr -d ' ')"
            else
                printf 'model_options: invalid\n'
                status=1
            fi
            if command -v agy >/dev/null 2>&1; then
                local agy_catalog=""
                local agy_ids=""
                local alias_models=0
                local alias_rows=0
                agy_catalog="$(agy models 2>/dev/null || true)"
                agy_ids="$(printf '%s\n' "$agy_catalog" | awk '{print $1}')"
                while IFS= read -r model; do
                    [[ -z "$model" || "$model" == "-" ]] && continue
                    alias_rows=$((alias_rows + 1))
                    if grep -qxF -- "$model" <<<"$agy_ids"; then
                        alias_models=$((alias_models + 1))
                    fi
                done < <(_glot_delegates_list agy | cut -f3)
                printf 'delegate_model_available_agy: %s de / of %s en AGY / in AGY\n' \
                    "$alias_models" "$alias_rows"
            else
                printf 'delegate_model_available_agy: (sin agy / no agy)\n'
            fi
        else
            printf 'delegates_file: (no encontrado / not found)\n'
            status=1
        fi

        if [[ -n "${GLOT_DELEGATE_COP:-}" ]]; then
            printf 'delegate_cop: (configurado / configured)\n'
        elif [[ -n "${GLOT_DELEGATE:-}" ]]; then
            printf 'delegate_cop: (configurado / configured)\n'
            _glot_info 'GLOT_DELEGATE es el alias antiguo / is the old alias: GLOT_DELEGATE_COP'
        else
            printf 'delegate_cop: (sin configurar / not configured)\n'
        fi
        if [[ -n "${GLOT_DELEGATE_AGY:-}" ]]; then
            printf 'delegate_agy: (configurado / configured)\n'
        else
            printf 'delegate_agy: (sin configurar / not configured)\n'
        fi
        if [[ -n "${GLOT_VALIDATOR:-}" ]]; then
            printf 'validator: (configurado / configured)\n'
        else
            printf 'validator: (sin configurar; Copilot CLI por defecto / not configured; Copilot CLI by default)\n'
        fi

        if command -v copilot >/dev/null 2>&1; then
            printf 'copilot: %s\n' "$("$(command -v copilot)" --version 2>/dev/null | head -1 || printf 'instalado / installed')"
        else
            printf 'copilot: (no encontrado / not found)\n'
        fi

        local shell=""
        for shell in bash zsh; do
            if _glot_completion_file "$shell" >/dev/null; then
                printf 'completion_%s: yes\n' "$shell"
            else
                printf 'completion_%s: no (no encontrado / not found)\n' "$shell"
                status=1
            fi
        done

        if data="$(_glot_roadmap_modules)"; then
            printf 'roadmap_modules: %s\n' "$(printf '%s\n' "$data" | wc -l | tr -d ' ')"
        else
            printf 'roadmap_modules: (no reconocido / not recognised)\n'
            status=1
        fi

        # Instalación y shells (L8): dónde está la copia, si se quedó vieja respecto al
        # clon, si su carpeta está en el PATH y si la capa cargable está activa en esta
        # shell (lo sabe porque la función exporta `GLOT_LOADED` al delegar en el programa).
        local install_dir=""
        local install_meta=""
        local install_sha=""
        local install_data_sha=""
        local install_version="-"
        local install_source="-"
        local install_stale="no"
        local install_copy="-"
        local install_source_state="-"
        local install_sha_now=""
        local install_sha_src=""
        local install_bin_dir=""
        local install_rc=""
        local install_rc_file=""
        local shell_version=""
        local shells_seen=""

        install_dir="$(_glot_install_dir 2>/dev/null || true)"
        if [[ -n "$install_dir" && -r "$install_dir/glot.sh" ]]; then
            printf 'install: yes (%s)\n' "$install_dir"
            install_meta="$(_glot_install_meta "$install_dir")"
            if [[ -r "$install_meta" ]]; then
                install_version="$(sed -n 's/^version=//p' "$install_meta" | head -1)"
                install_source="$(sed -n 's/^source=//p' "$install_meta" | head -1)"
                install_sha="$(sed -n 's/^sha=//p' "$install_meta" | head -1)"
                install_data_sha="$(sed -n 's/^data_sha=//p' "$install_meta" | head -1)"
            fi
            printf 'install_version: %s\n' "${install_version:--}"
            printf 'install_source: %s\n' "${install_source:--}"
            # Las **dos orillas** se miden por separado (v1.4.0): la copia frente a lo que se
            # instaló —un retoque a mano— y la fuente frente a lo instalado —el clon avanzó—.
            # El remedio es el mismo (`glot install`), pero decir cuál cambió evita llamar
            # vieja a una copia intacta solo porque el clon se movió, y evita "arreglar" con
            # una reinstalación un origen que ya no está.
            if [[ -n "$install_sha" && "$install_sha" != "-" ]]; then
                install_sha_now="$(_glot_install_fingerprint "$install_dir" || true)"
                if [[ "$install_sha_now" == "$install_sha" ]]; then
                    install_copy="ok"
                else
                    install_copy="tweaked"
                    install_stale="yes"
                fi

                install_sha_src=""
                if [[ -r "$install_source/glot.sh" ]]; then
                    install_sha_src="$(_glot_install_fingerprint "$install_source" || true)"
                fi
                if [[ -z "$install_source" ]]; then
                    install_source_state="-"
                elif [[ -z "$install_sha_src" ]]; then
                    install_source_state="moved"
                elif [[ "$install_sha_src" == "$install_sha" ]]; then
                    install_source_state="ok"
                else
                    install_source_state="stale"
                    install_stale="yes"
                fi

                if [[ "$install_stale" == "yes" ]]; then
                    _glot_info 'la copia se quedó atrás / the copy is behind: glot install'
                fi
            fi
            printf 'install_stale: %s\n' "$install_stale"
            printf 'install_copy: %s\n' "$install_copy"
            printf 'install_source_state: %s\n' "$install_source_state"
            # La deriva de datos se informa aparte: saber que la copia entera está vieja no
            # dice si lo viejo es el script o el catálogo, y lo segundo es lo que pasa al
            # actualizar el tooling sin reinstalar.
            if [[ -n "$install_data_sha" && "$install_data_sha" != "-" ]]; then
                if [[ "$(_glot_install_fingerprint "$install_dir" data || true)" == "$install_data_sha" ]]; then
                    printf 'install_data: ok (%s)\n' "$install_data_sha"
                else
                    printf 'install_data: stale (%s)\n' "$install_data_sha"
                fi
            else
                printf 'install_data: (sin metadatos / no metadata)\n'
            fi
        else
            printf 'install: no (%s)\n' "$install_dir"
        fi

        install_bin_dir="$(dirname -- "$(_glot_install_bin 2>/dev/null || printf '%s' -)")"
        if [[ -n "$install_bin_dir" && ":$PATH:" == *":$install_bin_dir:"* ]]; then
            printf 'install_path: yes (%s)\n' "$install_bin_dir"
        else
            printf 'install_path: no (%s no está en PATH / not in PATH)\n' "$install_bin_dir"
        fi

        for shell in bash zsh; do
            command -v "$shell" >/dev/null 2>&1 || continue
            install_rc_file="$(_glot_rc_file "$shell")"
            if [[ -r "$install_rc_file" ]] && grep -qF '# >>> glot (install) >>>' "$install_rc_file" 2>/dev/null; then
                install_rc+="$shell:yes "
            else
                install_rc+="$shell:no "
            fi
            case "$shell" in
                bash) shell_version="$(bash --version 2>/dev/null | head -1 | sed 's/.*version \([0-9.]*\).*/\1/')" ;;
                zsh) shell_version="$(zsh --version 2>/dev/null | awk '{print $2}')" ;;
            esac
            shells_seen+="$shell ${shell_version:--} "
        done
        printf 'shell: %s\n' "${shells_seen:-ninguno / none}"
        printf 'install_rc: %s\n' "${install_rc:-ninguno / none}"
        if [[ -n "${GLOT_LOADED:-}" ]]; then
            printf 'shell_loaded: yes (capa cargable / loadable layer)\n'
        else
            printf 'shell_loaded: no (se ejecuta como programa / it runs as a program)\n'
        fi

        # Toolchains (L9 se queda para instalarlas): aquí solo se comprueba el dato que
        # declara una serie verificada por lenguaje.
        if ! _glot_doctor_toolchains "$registered"; then
            status=1
        fi

        printf 'evidence_dir: %s\n' "$root/docs/evidence"
        printf 'evidence_files: %s\n' \
            "$(find "$root/docs/evidence" -mindepth 3 -name '*.md' 2>/dev/null | wc -l | tr -d ' ')"
    fi

    return "$status"
}

# _glot_doctor_toolchains <registrados> — bloque `toolchains` del doctor. Informa de la
# **cobertura** del catálogo y de cuántas de las filas declaradas están **presentes** en el
# entorno, y comprueba la **serie** del lenguaje del sprint en curso: solo esa fila se
# ejecuta, porque arrancar las 45 toolchains declaradas cuesta unos 5 segundos medidos
# (kotlin 1,3 s, ballerina 0,5 s, groovy 0,4 s) y `doctor` se ejecuta a menudo. La cobertura
# y la presencia cuestan un `command -v` por fila.
# Estados de la fila comprobada: `ok` (coincide por prefijo), `differs` (hay versión y no
# coincide: el dato se quedó atrás, se informa y **no** cambia el código), `missing` (el
# comando no está) y `unknown` (fila fuera de .gitmodules o sin versión legible).
# Códigos: 0 todo presente · 1 falta una herramienta declarada o el dato no cuadra.
_glot_doctor_toolchains() {
    local registered="$1"
    local file=""
    local langs=""
    local sprint=""
    local row=""
    local lang=""
    local cmd=""
    local want=""
    local tool=""
    local out=""
    local seen=""
    local rows=0
    local present=0
    local missing=""
    local status=0

    if ! file="$(_glot_toolchains_file)" || [[ ! -r "$file" ]]; then
        printf 'toolchains_file: (no encontrado / not found)\n'
        printf 'toolchains: 0 de / of %s lenguajes con serie verificada / languages with a verified series\n' "$registered"
        return 0
    fi
    printf 'toolchains_file: %s\n' "$file"

    langs="$(_glot_langs || true)"
    sprint="$(_glot_state_get lang 2>/dev/null || true)"

    # El lenguaje del sprint solo cuenta si tiene fila declarada: la última vuelta de este
    # mismo bucle lo comprueba.
    while IFS=$'\t' read -r lang cmd want; do
        [[ -n "$lang" ]] || continue
        rows=$((rows + 1))

        if [[ $'\n'"$langs"$'\n' != *$'\n'"$lang"$'\n'* ]]; then
            printf 'toolchain_%s: unknown (fuera de .gitmodules / not in .gitmodules)\n' "$lang"
            status=1
            continue
        fi

        tool="$(_glot_tool_of "$cmd")"
        if command -v "$tool" >/dev/null 2>&1; then
            present=$((present + 1))
        else
            missing+="$lang "
            printf 'toolchain_%s: missing (no encontrado / not found: %s)\n' "$lang" "$tool"
        fi
    done < <(_glot_toolchains_list)

    if [[ -n "$missing" ]]; then
        status=1
    fi

    printf 'toolchains: %s de / of %s lenguajes con serie verificada / languages with a verified series\n' "$rows" "$registered"
    printf 'toolchains_present: %s de / of %s presentes / present\n' "$present" "$rows"

    # La serie declarada se comprueba del lenguaje del sprint, que es el que se va a usar.
    # Si esa fila falta o su comando no está, ya lo dice el bucle de arriba: aquí solo se
    # comprueba la serie, que es lo que el bucle no mira.
    if [[ -z "$sprint" ]]; then
        printf 'toolchain_sprint: - (sin sprint en curso / no sprint in progress)\n'
    else
        row="$(_glot_toolchains_list | awk -F'\t' -v want="$sprint" '$1 == want { print; exit }')"
        if [[ -z "$row" ]]; then
            printf 'toolchain_%s: - (sin serie declarada / no declared series)\n' "$sprint"
        else
            cmd="$(printf '%s\n' "$row" | cut -f2)"
            want="$(printf '%s\n' "$row" | cut -f3)"
            tool="$(_glot_tool_of "$cmd")"
            if ! command -v "$tool" >/dev/null 2>&1; then
                status=1
            else
                out="$(eval "$cmd" 2>&1 | head -20 || true)"
                seen="$(_glot_version_seen "$out")"
                if [[ -z "$seen" ]]; then
                    printf 'toolchain_%s: unknown (sin versión legible / no readable version)\n' "$sprint"
                    status=1
                elif [[ "$seen" == "$want"* ]]; then
                    printf 'toolchain_%s: ok (%s = %s)\n' "$sprint" "$seen" "$want"
                else
                    printf 'toolchain_%s: differs (%s ≠ / vs %s)\n' "$sprint" "$seen" "$want"
                fi
            fi
        fi
    fi

    return "$status"
}

# --- verbos del almacén ------------------------------------------------------

_glot_cmd_set() {
    local key="${1:-}"
    local value="${2:-}"

    if [[ $# -lt 2 ]]; then
        _glot_error 'faltan argumentos / missing arguments (glot set <clave> <valor>)'
        return 2
    fi
    if ! _glot_key_valid "$key"; then
        _glot_error "clave inválida / invalid key: $key (admite / allows [A-Za-z0-9_.-])"
        return 2
    fi
    if ! _glot_value_valid "$value"; then
        _glot_error 'el valor no admite saltos de línea / value does not accept line breaks'
        return 2
    fi

    # Las claves de modelo por delegado aceptan un **alias** de `data/delegates.tsv` (o un
    # id de esa misma tabla): se valida aquí, antes de escribir, para que un alias inventado no
    # llegue al estado y falle al delegar. `model` ya no es una clave reservada.
    case "$key" in
        antigravity-model)
            if ! _glot_delegate_model agy "$value" >/dev/null 2>&1; then
                _glot_error "alias de modelo desconocido para AGY / unknown AGY model alias: $value"
                _glot_info "valen / valid: $(_glot_delegate_aliases agy | tr '\n' ' ')"
                return 2
            fi
            ;;
        copilot-model)
            if ! value="$(_glot_delegate_model copilot "$value")"; then
                _glot_error "alias de modelo desconocido para Copilot / unknown Copilot model alias: $value"
                _glot_info "valen / valid: $(_glot_delegate_aliases copilot | tr '\n' ' ')"
                return 2
            fi
            ;;
        open-router-model)
            if ! _glot_delegate_model open-router "$value" >/dev/null; then
                _glot_error "alias OpenRouter desconocido / unknown OpenRouter alias: $value"
                return 2
            fi
            ;;
    esac

    if ((_glot_dry_run)); then
        printf '%s=%s\n' "$key" "$value"
        return 0
    fi

    _glot_state_rewrite set "$key" "$value" || return $?
    _glot_info "set: $key"
    return 0
}

_glot_cmd_get() {
    local key="${1:-}"
    local value=""

    if [[ -z "$key" ]]; then
        _glot_error 'falta la clave / missing key (glot get <clave>)'
        return 2
    fi
    if ! _glot_key_valid "$key"; then
        _glot_error "clave inválida / invalid key: $key"
        return 2
    fi

    local rc=0
    value="$(_glot_state_get "$key")" || rc=$?
    if ((rc == 0)); then
        printf '%s\n' "$value"
        return 0
    fi
    if ((rc == 3)); then
        return 3
    fi

    _glot_error "clave no encontrada / key not found: $key"
    return 1
}

_glot_cmd_unset() {
    local key="${1:-}"

    if [[ -z "$key" ]]; then
        _glot_error 'falta la clave / missing key (glot unset <clave>)'
        return 2
    fi
    if ! _glot_key_valid "$key"; then
        _glot_error "clave inválida / invalid key: $key"
        return 2
    fi

    if ((_glot_dry_run)); then
        printf 'unset %s\n' "$key"
        return 0
    fi

    if ! _glot_state_get "$key" >/dev/null; then
        _glot_info "unset: $key (no estaba / was not set)"
        return 0
    fi

    _glot_state_rewrite unset "$key" || return $?
    _glot_info "unset: $key"
    return 0
}

_glot_cmd_list() {
    _glot_state_list
}

_glot_cmd_path() {
    local file=""

    file="$(_glot_state_file)" || {
        _glot_error 'no se pudo resolver la ruta del estado / cannot resolve the state path'
        return 1
    }

    printf '%s\n' "$file"
}

# --- verbos del catálogo ------------------------------------------------------

# _glot_cmd_langs — catálogo de lenguajes: lenguaje<TAB>comando nativo de pruebas.
_glot_cmd_langs() {
    local data=""
    local lang=""
    local test_cmd=""

    data="$(_glot_langs)" || {
        _glot_error 'no se pudo leer .gitmodules / cannot read .gitmodules'
        return 1
    }
    if [[ -z "$data" ]]; then
        _glot_error 'no hay lenguajes registrados en .gitmodules / no languages registered in .gitmodules'
        return 1
    fi

    while IFS= read -r lang; do
        test_cmd="$(_glot_native_test "$lang")" || test_cmd="-"
        printf '%s\t%s\n' "$lang" "$test_cmd"
    done <<<"$data"
}

# _glot_cmd_modules [fase] — catálogo de módulos:
#   id<TAB>fase<TAB>modulo<TAB>especificacion
_glot_cmd_modules() {
    local phase="${1:-}"
    local root=""
    local data=""
    local p=""
    local m=""
    local spec=""
    local found=0

    if [[ $# -gt 1 ]]; then
        _glot_error 'uso / usage: glot modules [fase]'
        _glot_hint
        return 2
    fi

    root="$(_glot_repo_root)" || {
        _glot_error 'no se detectó la raíz del monorepo / monorepo root not detected'
        return 1
    }
    data="$(_glot_roadmap_modules)" || return 1

    while IFS=$'\t' read -r p m _ _ _ _; do
        [[ -z "$phase" || "$p" == "$phase" ]] || continue
        spec="$(_glot_spec_path "$root" "$p" "$m")" || spec="-"
        printf '%s\t%s\t%s\t%s\n' "core.$p.$m" "$p" "$m" "$spec"
        found=1
    done <<<"$data"

    if ((found == 0)); then
        _glot_error "fase sin módulos / phase with no modules: $phase"
        return 1
    fi
}

# _glot_cmd_models — catálogo de modelos (`data/models.tsv`) tal cual, una línea por perfil:
#   perfil<TAB>modelo Copilot<TAB>esfuerzo<TAB>créditos<TAB>tier de auto<TAB>encargos<TAB>modelo AGY
# El **perfil es la clave** (lo declara el frontmatter de la plantilla) y el campo 7 es el
# modelo del delegado de AGY. Los **alias** que aceptan `glot set antigravity-model` y
# `glot set copilot-model` los publica `glot delegates` (`data/delegates.tsv`), que es lo que
# alimenta ese autocompletado.
_glot_cmd_models() {
    local data=""

    if [[ $# -gt 0 ]]; then
        _glot_error 'uso / usage: glot models'
        _glot_hint
        return 2
    fi

    data="$(_glot_models_list)" || {
        _glot_error 'no se encontró el catálogo de modelos / models catalogue not found: data/models.tsv'
        return 1
    }
    if [[ -z "$data" ]]; then
        _glot_error 'catálogo de modelos vacío / empty models catalogue: data/models.tsv'
        return 1
    fi

    printf '%s\n' "$data"
}

# _glot_cmd_delegates [delegado] — catálogo de alias de modelo por delegado
# (`data/delegates.tsv`): delegado<TAB>alias<TAB>modelo, en el orden del archivo (de **más
# barato a más caro**). Es el dato del que se alimenta el autocompletado de `glot set
# antigravity-model` y `glot set copilot-model`, como `langs` alimenta el de lenguajes. Sin
# argumento publica el catálogo entero; con `agy` o `copilot`, solo las filas de ese delegado.
_glot_cmd_delegates() {
    local want="${1:-}"
    local data=""
    if [[ "$want" == antigravity ]]; then want=agy; fi

    if [[ $# -gt 1 ]]; then
        _glot_error 'uso / usage: glot delegates [delegado]'
        _glot_hint
        return 2
    fi
    if [[ -n "$want" ]] && ! _glot_delegate_table_known "$want"; then
        _glot_error "delegado desconocido / unknown delegate: $want"
        _glot_info 'valen / valid: antigravity (agy), copilot, open-router'
        return 2
    fi

    data="$(_glot_delegates_list "$want")" || {
        _glot_error 'no se encontró el catálogo de delegados / delegates catalogue not found: data/delegates.tsv'
        return 1
    }
    [[ -n "$data" ]] || return 0

    printf '%s\n' "$data"
}

# _glot_cmd_progress [fase] — estado del roadmap. Sin fase imprime los contadores
# globales en clave=valor; con fase, una línea por módulo:
#   modulo<TAB>estado<TAB>hechos<TAB>total
_glot_cmd_progress() {
    local phase="${1:-}"
    local data=""
    local p=""
    local m=""
    local status=""
    local done=0
    local total=0
    local listados="-"
    local registrados=0
    local modulos=0
    local homologados=0
    local pares_hechos=0
    local pares_total=0
    local found=0

    if [[ $# -gt 1 ]]; then
        _glot_error 'uso / usage: glot progress [fase]'
        _glot_hint
        return 2
    fi

    registrados="$(_glot_langs | wc -l | tr -d ' ')"
    data="$(_glot_roadmap_modules)" || return 1

    if [[ -n "$phase" ]]; then
        while IFS=$'\t' read -r p m status done total _; do
            [[ "$p" == "$phase" ]] || continue
            # El denominador es siempre el de lenguajes registrados: los módulos sin
            # contador en el roadmap no lo traen.
            ((total > 0)) || total="$registrados"
            printf '%s\t%s\t%s\t%s\n' "$m" "$status" "$done" "$total"
            found=1
        done <<<"$data"

        if ((found == 0)); then
            _glot_error "fase sin módulos / phase with no modules: $phase"
            return 1
        fi
        return 0
    fi

    while IFS=$'\t' read -r p m status done total listados; do
        modulos=$((modulos + 1))
        pares_hechos=$((pares_hechos + done))
        if ((total > 0)) && ((done == total)); then
            homologados=$((homologados + 1))
        fi
        # El contador del roadmap no debería contradecir su propia lista de lenguajes
        # ni el número de lenguajes registrados.
        if [[ "$listados" != "-" ]] && ((listados != done)); then
            _glot_warn "contador y lista no cuadran / counter and list disagree: core.$p.$m ($done/$total frente a / versus $listados lenguajes)"
        fi
        if ((total > 0)) && ((total != registrados)); then
            _glot_warn "denominador del roadmap distinto de los registrados / roadmap denominator differs from the registered ones: core.$p.$m ($total frente a / versus $registrados)"
        fi
    done <<<"$data"

    pares_total=$((modulos * registrados))

    printf 'registrados=%s\n' "$registrados"
    printf 'homologados=%s\n' "$homologados"
    printf 'modulos=%s\n' "$modulos"
    printf 'pares_hechos=%s\n' "$pares_hechos"
    printf 'pares_total=%s\n' "$pares_total"
}

# _glot_cmd_completion <shell> — imprime el guion de autocompletado en stdout. No lo
# instala: eso es cosa de `install`, que es quien toca el shell del usuario.
_glot_cmd_completion() {
    local shell="${1:-bash}"
    local file=""

    if [[ $# -gt 1 ]]; then
        _glot_error 'uso / usage: glot completion [bash|zsh]'
        _glot_hint
        return 2
    fi

    case "$shell" in
        bash | zsh) ;;
        *)
            _glot_error "shell no soportado / unsupported shell: $shell"
            _glot_info 'soportados / supported: bash, zsh'
            return 2
            ;;
    esac

    if ! file="$(_glot_completion_file "$shell")"; then
        _glot_error "autocompletado no encontrado / completion not found: glot.$shell"
        return 1
    fi

    cat -- "$file"
}

# --- ejecución (L3) ----------------------------------------------------------

# _glot_exec_target <args...> — resuelve lenguaje, fase y módulo para `test`/`verify`:
# los argumentos mandan y el estado completa lo que falte. Imprime
# `lenguaje<TAB>fase<TAB>módulo` y devuelve 1 si falta un dato o 3 si el estado no se
# puede leer.
_glot_exec_target() {
    local -a pos=()
    local arg=""
    local lang=""
    local target=""
    local phase=""
    local module=""
    local root=""
    local rc=0

    for arg in "$@"; do
        case "$arg" in
            -*)
                _glot_error "opción desconocida / unknown option: $arg"
                _glot_hint
                return 2
                ;;
        esac
        pos+=("$arg")
    done

    case "${#pos[@]}" in
        0) ;;
        1)
            if [[ "${pos[0]}" == */* ]]; then
                target="${pos[0]}"
            else
                lang="${pos[0]}"
            fi
            ;;
        2)
            lang="${pos[0]}"
            target="${pos[1]}"
            ;;
        *)
            _glot_error 'uso / usage: glot <test|verify> [lenguaje] [fase/módulo]'
            _glot_hint
            return 2
            ;;
    esac

    if [[ -z "$lang" ]]; then
        lang="$(_glot_state_get lang)" || rc=$?
        if ((rc == 3)); then
            return 3
        fi
    fi

    # Dentro de un submódulo el lenguaje es evidente: se deduce del directorio, igual
    # que hace `use`. Los argumentos mandan siempre y el estado del sprint manda
    # sobre el directorio; esto es solo el último recurso, para que
    # `cd php && glot test algorithms/naive_sort` funcione sin `use` previo.
    if [[ -z "$lang" ]]; then
        root="$(_glot_repo_root || true)"
        if [[ -n "$root" ]]; then
            lang="$(_glot_lang_from_path "$root" || true)"
        fi
    fi

    if [[ -z "$target" ]]; then
        phase="$(_glot_state_get phase 2>/dev/null || true)"
        module="$(_glot_state_get module 2>/dev/null || true)"
        if [[ -n "$phase" && -n "$module" ]]; then
            target="$phase/$module"
        fi
    fi

    if [[ -z "$lang" || -z "$target" ]]; then
        _glot_error 'faltan datos del sprint / missing sprint data'
        _glot_info 'sitúa el trabajo primero / place the work first: glot use <lenguaje> <fase>/<módulo>'
        return 1
    fi

    phase="${target%%/*}"
    module="${target#*/}"
    if [[ -z "$phase" || -z "$module" || "$phase" == "$target" ]]; then
        _glot_error "fase/módulo mal formados / malformed phase/module: $target"
        return 2
    fi

    if ! _glot_langs | grep -qx -- "$lang"; then
        _glot_error "lenguaje no registrado en .gitmodules / language not in .gitmodules: $lang"
        return 1
    fi

    root="$(_glot_repo_root)" || {
        _glot_error 'no se detectó la raíz del monorepo / monorepo root not detected'
        return 1
    }

    if [[ ! -d "$root/$lang/core/$phase" ]]; then
        _glot_error "fase inexistente / missing phase: $phase"
        return 1
    fi

    if ! module="$(_glot_canon_module "$root" "$phase" "$module")"; then
        _glot_error "módulo desconocido / unknown module: $phase/$module"
        _glot_info "mira el catálogo / check the catalogue: glot modules $phase"
        return 1
    fi

    printf '%s\t%s\t%s\n' "$lang" "$phase" "$module"
}

# _glot_cmd_run test|verify [args...] — cuerpo común de la capa de ejecución: resuelve
# el objetivo, lee la plantilla del catálogo de datos, resuelve sus marcadores y la
# ejecuta en el directorio del módulo. La salida del runner va a stdout tal cual: es el
# dato. Códigos: 0 correcto · 4 la verificación falló.
_glot_cmd_run() {
    local kind="$1"
    local field=""
    local root=""
    local target=""
    local lang=""
    local phase=""
    local module=""
    local dir=""
    local template=""
    local cmd=""
    local rc=0

    shift

    case "$kind" in
        test) field=3 ;;
        verify) field=4 ;;
        *)
            _glot_error "verbo de ejecución desconocido / unknown execution verb: $kind"
            return 2
            ;;
    esac

    target="$(_glot_exec_target "$@")" || return $?

    IFS=$'\t' read -r lang phase module <<<"$target"

    root="$(_glot_repo_root)" || {
        _glot_error 'no se detectó la raíz del monorepo / monorepo root not detected'
        return 1
    }

    template="$(_glot_lang_field "$lang" "$field")" || {
        _glot_error "lenguaje fuera del catálogo de datos / language missing from the data catalogue: $lang"
        _glot_info "revisa / check: glot doctor"
        return 1
    }

    if [[ "$template" == "-" ]]; then
        _glot_info "sin verificador para $lang: se omite / no verifier for $lang: skipped"
        printf 'skipped\n'
        return 0
    fi

    dir="$(_glot_module_dir "$root" "$lang" "$phase" "$module")"
    if [[ ! -d "$dir" ]]; then
        _glot_error "el módulo no existe / module not found: $dir"
        _glot_info "sitúalo primero / place it first: glot use $lang $phase/$module"
        return 1
    fi

    if ! cmd="$(_glot_expand_command "$dir" "$module" "$template")"; then
        return 1
    fi

    if ((_glot_dry_run)); then
        printf 'cd %s && %s\n' "$dir" "$cmd"
        return 0
    fi

    _glot_info "$kind: $cmd"

    (cd -- "$dir" && eval "$cmd") || rc=$?

    if ((rc != 0)); then
        _glot_warn "$kind falló / failed: $lang $phase/$module (código / code $rc)"
        return 4
    fi

    _glot_info "$kind: en verde / green"
    return 0
}

_glot_cmd_test() {
    _glot_cmd_run test "$@"
}

_glot_cmd_verify() {
    _glot_cmd_run verify "$@"
}

_glot_cmd_sync_build() {
    local component="${1:-}"
    local hs_module="${2:-}"
    local target="" lang="" phase="" module="" root="" dir="" data="" mode=apply

    if [[ ( "$component" != library && "$component" != test ) || -z "$hs_module" ]]; then
        _glot_error 'uso / usage: glot sync-build <library|test> <Haskell.Module> [lenguaje] [fase/módulo]'
        return 2
    fi
    shift 2
    target="$(_glot_exec_target "$@")" || return $?
    IFS=$'\t' read -r lang phase module <<<"$target"
    if [[ "$lang" != haskell ]]; then
        _glot_error "sync-build no disponible para / not available for: $lang"
        return 1
    fi
    root="$(_glot_repo_root)" || {
        _glot_error 'no se detectó la raíz del monorepo / monorepo root not detected'
        return 1
    }
    dir="$(_glot_module_dir "$root" "$lang" "$phase" "$module")"
    if [[ -L "$root/$lang" || -L "$root/$lang/core" || -L "$root/$lang/core/$phase" ||
          -L "$dir" || ! -d "$dir" ]]; then
        _glot_error 'directorio del módulo ausente o inseguro / missing or unsafe module directory'
        return 1
    fi
    data="$(_glot_data_dir)" || {
        _glot_error 'falta el catálogo de datos / missing data catalogue'
        return 1
    }
    if [[ ! -f "$data/haskell_sync.sh" ]]; then
        _glot_error 'falta el sincronizador Haskell / missing Haskell synchronizer'
        return 1
    fi
    ((_glot_dry_run)) && mode=dry-run
    (cd -- "$dir" && bash "$data/haskell_sync.sh" "$module" "$component" "$hs_module" "$mode")
}

# --- delegación (L4) ---------------------------------------------------------

# _glot_prompts_dir — carpeta de las plantillas versionadas del tooling.
_glot_prompts_dir() {
    local dir=""

    for dir in "$GLOT_SCRIPT_DIR/prompts" "$GLOT_SCRIPT_DIR/../prompts"; do
        if [[ -d "$dir" ]]; then
            printf '%s\n' "$dir"
            return 0
        fi
    done

    return 1
}

# _glot_prompt_file <encargo> — plantilla versionada del encargo. La fuente única es
# `glot/prompts/`, junto al tooling.
_glot_prompt_file() {
    local name="$1"
    local dir=""

    if dir="$(_glot_prompts_dir)" && [[ -r "$dir/$name.prompt.md" ]]; then
        printf '%s\n' "$dir/$name.prompt.md"
        return 0
    fi

    return 1
}

# _glot_prompt_field <archivo> <campo> — campo del frontmatter de la plantilla.
_glot_prompt_field() {
    local file="$1"
    local field="$2"
    local line=""
    local seen=0

    while IFS= read -r line; do
        if ((seen < 2)) && [[ "$line" == "---" ]]; then
            seen=$((seen + 1))
            continue
        fi
        ((seen >= 2)) && break
        if [[ "$line" == "$field: "* ]]; then
            printf '%s\n' "${line#"$field: "}"
            return 0
        fi
    done <"$file"

    return 1
}

# _glot_prompt_body <archivo> — la plantilla sin el frontmatter de VS Code, que al
# pegar el encargo solo estorba.
_glot_prompt_body() {
    local file="$1"
    local line=""
    local seen=0

    while IFS= read -r line; do
        if ((seen < 2)) && [[ "$line" == "---" ]]; then
            seen=$((seen + 1))
            continue
        fi
        ((seen >= 2)) && printf '%s\n' "$line"
    done <"$file"
}

# _glot_prompts_list — registro de encargos:
# nombre<TAB>paso<TAB>modelo<TAB>descripción.
_glot_prompts_list() {
    local dir=""
    local file=""
    local name=""
    local step=""
    local model=""
    local desc=""

    dir="$(_glot_prompts_dir)" || {
        _glot_error "no hay carpeta de plantillas / no prompts directory"
        return 1
    }

    for file in "$dir/"*.prompt.md; do
        [[ -e "$file" ]] || continue
        name="$(_glot_prompt_field "$file" name)" || name="$(basename -- "$file" .prompt.md)"
        step="$(_glot_prompt_field "$file" step)" || step="-"
        model="$(_glot_prompt_field "$file" profile)" || model="-"
        desc="$(_glot_prompt_field "$file" description)" || desc="-"
        printf '%s\t%s\t%s\t%s\n' "$name" "$step" "$model" "$desc"
    done
}

# _glot_prompt_registered <nombre> — ¿hay plantilla versionada para ese encargo? Es lo que
# usa la sugerencia de verbo desconocido.
_glot_prompt_registered() {
    local name="$1"
    local dir=""

    case "$name" in
        "" | */* | .* | *" "*) return 1 ;;
    esac

    dir="$(_glot_prompts_dir)" || return 1
    [[ -r "$dir/$name.prompt.md" ]]
}

# _glot_expand_state <lenguaje> <fase> <módulo> <texto> — resuelve los marcadores con
# las claves del estado del sprint, más `{Module}` (PascalCase) y `{module_dir}`.
# Un marcador que no se pueda resolver es un error: nunca texto literal escondido.
_glot_expand_state() {
    local lang="$1"
    local phase="$2"
    local module="$3"
    local text="$4"
    local root=""
    local spec=""
    local branch=""
    local marker=""

    root="$(_glot_repo_root)" || return 1
    spec="$(_glot_spec_path "$root" "$phase" "$module" || true)"
    branch="$(git -C "$root/$lang" symbolic-ref --short -q HEAD || true)"

    text="${text//\{lang\}/$lang}"
    text="${text//\{phase\}/$phase}"
    text="${text//\{module\}/$module}"
    text="${text//\{Module\}/$(_glot_pascal "$module")}"
    text="${text//\{repo\}/$lang}"
    text="${text//\{branch\}/$branch}"
    # `{spec}` sale **absoluta**: el delegado resuelve las rutas relativas contra el repositorio
    # en el que está (el submódulo), y con la ruta relativa buscaba `{lenguaje}/docs/…`, que no
    # existe (medido el 2026-09-30 con `suite` en crystal).
    text="${text//\{spec\}/${spec:+"$root/$spec"}}"
    text="${text//\{module_dir\}/$(_glot_module_dir "$root" "$lang" "$phase" "$module")}"

    if [[ "$text" =~ \{[A-Za-z_][A-Za-z_0-9]*\} ]]; then
        marker="${BASH_REMATCH[0]}"
        _glot_error "marcador sin resolver / unresolved placeholder: $marker"
        _glot_info "en la plantilla solo valen lang, phase, module, Module, repo, branch, spec y module_dir"
        _glot_info "only lang, phase, module, Module, repo, branch, spec and module_dir are valid in a template"
        return 1
    fi

    printf '%s\n' "$text"
}

# _glot_absolutize <raíz> <lenguaje> <texto> — deja **absolutas** las rutas del encargo que
# son relativas a la raíz del monorepo (`AGENTS.md`, `docs/…`, `glot/…` y `{lenguaje}/…`).
# El delegado resuelve las relativas contra el repositorio en el que está —el **submódulo**, no
# el monorepo— y buscaba `{lenguaje}/docs/…`, que no existe: turnos y créditos gastados en rutas
# que nunca van a estar (medido el 2026-09-30 con `suite` en crystal). Las rutas del submódulo
# (`core/…`, `src/…`, `test/…`) se quedan como están, que ésas sí se resuelven bien.
_glot_absolutize() {
    local root="$1"
    local lang="$2"
    local text="$3"
    local marker=$'\001'

    # No se toca lo que ya va precedido de `/` (una ruta absoluta) ni de un carácter de palabra
    # (`mydocs/`). El prefijo insertado es un centinela y se cambia al final, para que las reglas
    # no se pisen unas a otras.
    text="$(printf '%s\n' "$text" | sed -E \
        -e "s#(^|[^/[:alnum:]_.-])(AGENTS\.md|docs/|glot/)#\1${marker}/\2#g" \
        -e "s#(^|[^/[:alnum:]_.-])(${lang}/core/)#\1${marker}/\2#g")"
    printf '%s\n' "${text//$marker/$root}"
}

# _glot_prompt_build <encargo> [lenguaje] [fase/módulo] — encargo completo: cabecera
# con el estado del sprint y la plantilla expandida. Es el dato de `prompt`.
_glot_prompt_build() {
    local name="$1"
    local file=""
    local target=""
    local lang=""
    local phase=""
    local module=""
    local body=""
    local policy_file=""
    local policy=""
    local root=""
    local branch=""
    local spec=""
    local sources=""
    local source=""
    local source_list=""

    shift

    if ! file="$(_glot_prompt_file "$name")"; then
        _glot_error "encargo desconocido / unknown request: $name"
        _glot_info "disponibles / available: glot prompt"
        return 1
    fi

    target="$(_glot_exec_target "$@")" || return $?
    IFS=$'\t' read -r lang phase module <<<"$target"

    root="$(_glot_repo_root)" || return 1
    branch="$(git -C "$root/$lang" symbolic-ref --short -q HEAD || true)"
    spec="$(_glot_spec_path "$root" "$phase" "$module" || true)"

    if ! body="$(_glot_prompt_body "$file")"; then
        _glot_error "no se pudo leer la plantilla / cannot read the template: $file"
        return 1
    fi
    policy_file="$(dirname -- "$file")/Delegation_Policy.md"
    if [[ ! -r "$policy_file" || ! -s "$policy_file" ]] || ! policy="$(cat -- "$policy_file")"; then
        _glot_error "política de delegación ausente o ilegible / missing or unreadable delegation policy: $policy_file"
        return 1
    fi
    body="$policy"$'\n\n---\n\n'"$body"
    if ! body="$(_glot_expand_state "$lang" "$phase" "$module" "$body")"; then
        return 1
    fi

    # Las rutas de la plantilla que son relativas a la **raíz del monorepo** se imprimen
    # absolutas: el delegado las resuelve contra el repositorio en el que está (el submódulo)
    # y busca documentos que no existen.
    body="$(_glot_absolutize "$root" "$lang" "$body")"

    # Las fuentes que la plantilla declara en su frontmatter (`sources:`) tienen que estar
    # en el monorepo: si falta alguna, el encargo cita un documento que no existe y se avisa
    # por stderr. El código no cambia: el encargo se imprime igual, que es lo que se pidió.
    if sources="$(_glot_prompt_field "$file" sources)"; then
        local IFS=','
        for source in $sources; do
            source="${source#"${source%%[![:space:]]*}"}"
            source="${source%"${source##*[![:space:]]}"}"
            [[ -n "$source" ]] || continue
            [[ -e "$root/$source" ]] || _glot_warn "fuente ausente / missing source: $source"
            source_list+="- $root/$source"$'\n'
        done
        unset IFS
    fi

    printf '# Encargo `%s` — %s %s/%s\n\n' "$name" "$lang" "$phase" "$module"
    printf '| Clave | Valor |\n|-------|-------|\n'
    printf '| lang | %s |\n' "$lang"
    printf '| phase | %s |\n' "$phase"
    printf '| module | %s |\n' "$module"
    printf '| branch | %s |\n' "${branch:-detached}"
    if [[ -n "$spec" ]]; then
        printf '| spec | %s |\n' "$root/$spec"
    else
        printf '| spec | - |\n'
    fi
    printf '| repo | %s |\n' "$lang"
    printf '| root | %s |\n' "$root"
    printf '| module_dir | %s |\n' "$(_glot_module_dir "$root" "$lang" "$phase" "$module")"
    printf '\n**ES:** todas las rutas de este encargo son **absolutas** (`root` es la raíz del monorepo): ninguna se resuelve contra el submódulo ni contra `module_dir`.\n'
    printf '\n**EN:** every path in this request is **absolute** (`root` is the monorepo root): none resolves against the submodule or `module_dir`.\n'
    if [[ -n "$source_list" ]]; then
        printf '\n## Fuentes declaradas: leer antes de actuar / Declared sources: read before acting\n\n%s' "$source_list"
    fi
    printf '\n---\n\n%s\n' "$body"
}

# _glot_cmd_prompt [encargo] [lenguaje] [fase/módulo] — sin encargo, lista el
# registro; con encargo, imprime el encargo armado en stdout. No muta nada.
_glot_cmd_prompt() {
    local name="${1:-}"

    if [[ -z "$name" ]]; then
        _glot_prompts_list
        return $?
    fi

    _glot_prompt_build "$name" "${@:2}"
}

# --- delegados (v1.2.0) ------------------------------------------------------

# _glot_delegate_effective <delegado> — resuelve a `cop` o `agy` el delegado
# elegido. Sin argumento, con una sola variable configurada se usa esa; con varias hace falta
# elegir, y eso ya lo dijo `_glot_delegate_command`. Es lo que decide **de qué fuente** sale
# el modelo: los ids de Copilot y AGY no son los mismos.
_glot_delegate_effective() {
    local kind="$1"
    local cop="${GLOT_DELEGATE_COP:-${GLOT_DELEGATE:-}}"
    local agy="${GLOT_DELEGATE_AGY:-}"
    local count=0

    case "$kind" in
        copilot | cop) printf 'cop\n' ;;
        antigravity | agy) printf 'agy\n' ;;
        open-router) printf 'open-router\n' ;;
        "")
            [[ -n "$cop" ]] && count=$((count + 1))
            [[ -n "$agy" ]] && count=$((count + 1))
            ((count == 1)) || return 1
            if [[ -n "$cop" ]]; then printf 'cop\n'; return 0; fi
            printf 'agy\n'
            return 0
            ;;
        *) return 1 ;;
    esac
}

# _glot_delegate_command <delegado> [encargo] — resuelve la orden del delegado pedido.
# Las **dos** órdenes viven en el **entorno del autor** —`GLOT_DELEGATE_COP` y
# `GLOT_DELEGATE_AGY`—, nunca en el repositorio; `GLOT_DELEGATE`
# sigue valiendo como alias del de Copilot, que es lo ya documentado. Sin argumento se elige
# sola **si hay una**: con varias se pide elegir en vez de adivinar.
_glot_delegate_command() {
    local kind="$1"
    local cop="${GLOT_DELEGATE_COP:-${GLOT_DELEGATE:-}}"
    local agy="${GLOT_DELEGATE_AGY:-}"

    case "$kind" in
        "")
            if [[ -n "$cop" && -n "$agy" ]]; then
                _glot_error 'hay más de un delegado configurado / more than one delegate is configured'
                _glot_info 'elige uno / choose one: glot ask --delegate copilot|antigravity <encargo>'
                return 2
            fi
            if [[ -n "$cop" ]]; then
                printf '%s\n' "$cop"
                return 0
            fi
            if [[ -n "$agy" ]]; then
                printf '%s\n' "$agy"
                return 0
            fi
            _glot_error 'no hay delegado configurado / no delegate configured'
            _glot_info 'define GLOT_DELEGATE_COP o GLOT_DELEGATE_AGY / set GLOT_DELEGATE_COP or GLOT_DELEGATE_AGY'
            # El error trae las líneas de referencia: sin ellas el verbo dice qué variable
            # falta y deja al autor buscando el comando. Salen por stderr, que es el canal del
            # diagnóstico (el stdout de `ask` es la salida del delegado).
            _glot_delegates_hint >&2
            _glot_info 'o imprime el encargo / or print the request: glot prompt '"$2"
            return 1
            ;;
        copilot | cop)
            if [[ -z "$cop" ]]; then
                _glot_error 'el delegado de Copilot no está configurado / the Copilot delegate is not set'
                _glot_info 'define GLOT_DELEGATE_COP / set GLOT_DELEGATE_COP'
                _glot_delegates_hint cop >&2
                return 1
            fi
            printf '%s\n' "$cop"
            ;;
        open-router)
            if [[ -z "$cop" ]]; then
                _glot_error 'OpenRouter necesita GLOT_DELEGATE_COP / OpenRouter requires GLOT_DELEGATE_COP'
                _glot_delegates_hint cop >&2
                return 1
            fi
            printf '%s\n' "$cop"
            ;;
        antigravity | agy)
            if [[ -z "$agy" ]]; then
                _glot_error 'el delegado de Antigravity no está configurado / the Antigravity delegate is not set'
                _glot_info 'define GLOT_DELEGATE_AGY / set GLOT_DELEGATE_AGY'
                _glot_delegates_hint agy >&2
                return 1
            fi
            printf '%s\n' "$agy"
            ;;
        *)
            _glot_error "delegado desconocido / unknown delegate: $kind"
            _glot_info 'valen / valid: copilot, antigravity, open-router'
            return 2
            ;;
    esac

    return 0
}

# _glot_delegate_env [lenguaje] [fase/módulo] — exporta `GLOT_ROOT`, `GLOT_MODULE_DIR` y
# `GLOT_DELEGATE_SPEC` (la ruta de la especificación, relativa a la raíz) para el delegado y sus
# hijos, para que su orden cite las rutas **por variable** en vez de llevarlas escritas. El
# módulo es el del **encargo** —resuelto igual que su cabecera, argumentos → estado—, no otro del
# almacén. Se llama **sin** capturar la salida: dentro de un `$( )` el `export` se perdería.
_glot_delegate_env() {
    local target=""
    local lang=""
    local phase=""
    local module=""
    local root=""

    root="$(_glot_repo_root || true)"
    [[ -n "$root" ]] || return 0
    export GLOT_ROOT="$root"

    target="$(_glot_exec_target "$@" || true)"
    IFS=$'\t' read -r lang phase module <<<"$target"
    if [[ -n "$lang" && -n "$phase" && -n "$module" ]]; then
        GLOT_MODULE_DIR="$(_glot_module_dir "$root" "$lang" "$phase" "$module")"
        export GLOT_MODULE_DIR
        GLOT_DELEGATE_SPEC="$(_glot_spec_path "$root" "$phase" "$module" 2>/dev/null || true)"
        export GLOT_DELEGATE_SPEC
    fi

    return 0
}

# _glot_delegate_expand <orden> — resuelve `{root}` y `{module_dir}` con lo que dejó
# exportado `_glot_delegate_env`. La orden del delegado usa el **mismo vocabulario de
# marcadores** que el resto del tooling, y uno que no valga aquí es un error: mejor
# detenerse que lanzar una orden a la que le falta una ruta.
_glot_delegate_expand() {
    local order="$1"
    local probe=""
    local marker=""

    if [[ "$order" != *'{'* ]]; then
        printf '%s\n' "$order"
        return 0
    fi

    order="${order//\{root\}/${GLOT_ROOT:-}}"
    order="${order//\{module_dir\}/${GLOT_MODULE_DIR:-}}"
    order="${order//\{spec\}/${GLOT_DELEGATE_SPEC:-}}"
    order="${order//\{model\}/${GLOT_DELEGATE_MODEL:-}}"
    order="${order//\{effort\}/${GLOT_DELEGATE_EFFORT:-}}"
    order="${order//\{reasoning_args\}/${GLOT_DELEGATE_REASONING_ARGS:-}}"

    # Los `${VAR}` del shell son legítimos en la orden —es la forma de citar las rutas por
    # variable—, así que se apartan antes de buscar marcadores de glot sin resolver.
    probe="${order//\$\{[A-Za-z_][A-Za-z_0-9]*\}/}"
    if [[ "$probe" =~ \{[A-Za-z_][A-Za-z_0-9]*\} ]]; then
        marker="${BASH_REMATCH[0]}"
        _glot_error "marcador sin resolver en el delegado / unresolved placeholder in the delegate: $marker"
        _glot_info 'en la orden valen root, spec, module_dir, model y effort / root, spec, module_dir, model and effort are valid'
        return 1
    fi

    printf '%s\n' "$order"
}

# _glot_cmd_ask <encargo> [lenguaje] [fase/módulo] [--delegate copilot|antigravity] —
# arma el mismo encargo y lo envía al delegado por stdin. Sin delegado configurado no
# hay nada que hacer: 1. El modelo del encargo (perfil del catálogo, resuelto desde el
# `model:` de la plantilla) viaja por **entorno** (`COPILOT_MODEL`, y el tier de auto si
# el perfil lo declara), y con él `GLOT_ROOT` y `GLOT_MODULE_DIR`: es lo único que un
# delegado cualquiera puede leer sin que haya que inyectarle flags, que romperían un
# `GLOT_DELEGATE_COP='wc -l'`.
_glot_cmd_ask() (
    local delegate_kind=""
    local delegate_eff=""
    local name=""
    local request=""
    local template=""
    local profile=""
    local pname=""
    local pmodel=""
    local pagy_model=""
    local base_model=""
    local env_model=""
    local state_model=""
    local state_key=""
    local cat_name=""
    local profile_model=""
    local model_note=""
    local model=""
    local effort=""
    local credits=""
    local tier=""
    local requests=""
    local model_opt=""
    local effort_opt=""
    local env_prefix=""
    local delegate_order=""
    local -a rest=()
    local rc=0

    while (( $# > 0 )); do
        case "$1" in
            --delegate)
                if (( $# < 2 )); then
                    _glot_error 'falta el valor de --delegate / missing --delegate value'
                    _glot_info 'valen / valid: copilot, antigravity'
                    return 2
                fi
                delegate_kind="$2"
                shift 2
                ;;
            --delegate=*)
                delegate_kind="${1#*=}"
                shift
                ;;
            --model)
                if (( $# < 2 )); then
                    _glot_error 'falta el valor de --model / missing --model value'
                    return 2
                fi
                model_opt="$2"
                shift 2
                ;;
            --model=*)
                model_opt="${1#*=}"
                shift
                ;;
            --effort)
                if (( $# < 2 )); then
                    _glot_error 'falta el valor de --effort / missing --effort value'
                    return 2
                fi
                effort_opt="$2"
                shift 2
                ;;
            --effort=*)
                effort_opt="${1#*=}"
                shift
                ;;
            *)
                rest+=("$1")
                shift
                ;;
        esac
    done

    name="${rest[0]:-}"
    if [[ -z "$name" ]]; then
        _glot_error 'falta el encargo / missing request'
        _glot_error 'uso / usage: glot ask <encargo> [lenguaje] [fase/módulo] [--delegate copilot|antigravity]'
        _glot_info 'disponibles / available: glot prompt'
        return 2
    fi

    request="$(_glot_prompt_build "$name" "${rest[@]:1}")" || return $?
    delegate_order="$(_glot_delegate_command "$delegate_kind" "$name")" || return $?
    delegate_eff="$(_glot_delegate_effective "$delegate_kind")" || return 2

    _glot_model_resolve "$delegate_eff" "$name" "$model_opt" "$effort_opt" || return $?
    model="$GLOT_DELEGATE_MODEL"
    effort="$GLOT_DELEGATE_EFFORT"
    pname="$GLOT_DELEGATE_PROFILE"
    credits="$GLOT_DELEGATE_CREDITS"
    env_prefix="route=$delegate_eff model=$model effort=$effort"
    if [[ "$delegate_eff" != "agy" ]]; then env_prefix+=" COPILOT_MODEL=$model"; fi

    # Las rutas que la orden puede citar: `GLOT_ROOT` y `GLOT_MODULE_DIR`, las del
    # **encargo**. La llamada va **sin** capturar la salida, porque dentro de un `$( )`
    # el `export` se perdería.
    _glot_delegate_env "${rest[@]:1}"
    delegate_order="$(_glot_delegate_expand "$delegate_order")" || return $?
    if [[ "$effort" == "-" && "$delegate_order" == *--reasoning-effort* ]]; then
        _glot_error 'la orden fuerza un esfuerzo no soportado / command forces unsupported reasoning effort; use {reasoning_args}'
        return 2
    fi

    if ((_glot_dry_run)); then
        printf '%s <encargo de %s> | %s\n' "$env_prefix" "$name" "$delegate_order"
        return 0
    fi

    # El perfil se anuncia con **su** modelo para el delegado elegido (la columna 2 es la de Copilot
    # y la 7 la de AGY) y con el modelo efectivo solo cuando no coincide: así una asignación o un
    # `--model` se ven de un vistazo.
    _glot_info "perfil / profile: $pname ($delegate_eff $model, esfuerzo / effort $effort, cap $credits)"
    _glot_info "delegado / delegate: $delegate_eff"
    printf '%s\n' "$request" | eval "$delegate_order" || rc=$?

    if ((rc != 0)); then
        _glot_error "el delegado falló / the delegate failed: código / code $rc"
        return 1
    fi

    return 0
)

# --- perfiles de modelo por encargo (L6.5) -----------------------------------

# _glot_models_file — catálogo de perfiles: una fila por perfil, con el modelo como
# clave. Es el que decide el esfuerzo y el tope de créditos de cada encargo.
_glot_models_file() {
    local dir=""

    for dir in "$GLOT_SCRIPT_DIR/data" "$GLOT_SCRIPT_DIR/../data"; do
        if [[ -r "$dir/models.tsv" ]]; then
            printf '%s\n' "$dir/models.tsv"
            return 0
        fi
    done

    return 1
}

# _glot_models_list — perfiles tal cual: perfil<TAB>modelo<TAB>esfuerzo<TAB>créditos<TA
# B>tier de auto<TAB>encargos.
_glot_models_list() {
    local file=""
    local line=""

    file="$(_glot_models_file)" || return 1

    while IFS= read -r line || [[ -n "$line" ]]; do
        [[ -z "$line" || "$line" == '#'* ]] && continue
        printf '%s\n' "$line"
    done <"$file"
}

# --- alias de modelo por delegado (v1.7.0) -----------------------------------

# _glot_delegates_file — catálogo de modelos por delegado (`data/delegates.tsv`):
#   delegado<TAB>alias<TAB>modelo
# El orden de las filas de cada delegado es de **más barato
# a más caro**, que es el orden del autocompletado y el del escalado cuando se agotan límites.
_glot_delegates_file() {
    local dir=""

    for dir in "$GLOT_SCRIPT_DIR/data" "$GLOT_SCRIPT_DIR/../data"; do
        if [[ -r "$dir/delegates.tsv" ]]; then
            printf '%s\n' "$dir/delegates.tsv"
            return 0
        fi
    done

    return 1
}

# _glot_delegates_list [delegado] — el catálogo tal cual, o solo las filas de un delegado,
# una línea `delegado<TAB>alias<TAB>modelo` por alias, en el orden del archivo.
_glot_delegates_list() {
    local want="${1:-}"
    local file=""
    local d=""
    local a=""
    local m=""

    file="$(_glot_delegates_file)" || return 1

    while IFS=$'\t' read -r d a m || [[ -n "$d" ]]; do
        [[ -z "$d" || "$d" == '#'* ]] && continue
        [[ -n "$want" && "$d" != "$want" ]] && continue
        printf '%s\t%s\t%s\n' "$d" "$a" "$m"
    done <"$file"
}

# _glot_delegate_aliases <delegado> — los alias de ese delegado, en el orden del archivo.
_glot_delegate_aliases() {
    local delegate="$1"
    local d=""
    local a=""
    local m=""

    while IFS=$'\t' read -r d a m || [[ -n "$d" ]]; do
        [[ -z "$d" ]] && continue
        printf '%s\n' "$a"
    done < <(_glot_delegates_list "$delegate")
}

# _glot_delegate_table_known <delegado> — ¿ese delegado tiene filas en el catálogo?
_glot_delegate_table_known() {
    local want="$1"
    local d=""
    local a=""
    local m=""

    while IFS=$'\t' read -r d a m || [[ -n "$d" ]]; do
        [[ -z "$d" ]] && continue
        [[ "$d" == "$want" ]] && return 0
    done < <(_glot_delegates_list)

    return 1
}

# _glot_delegate_model <delegado> <alias|modelo> — resuelve a su modelo el alias del
# delegado. Acepta también un id que ya esté en la tabla de ese delegado, para que un valor
# pegado a mano siga valiendo. Sin coincidencia devuelve `1`.
_glot_delegate_model() {
    local delegate="$1"
    local want="$2"
    local d=""
    local a=""
    local m=""

    while IFS=$'\t' read -r d a m || [[ -n "$d" ]]; do
        [[ -z "$d" ]] && continue
        if [[ "$a" == "$want" || "$m" == "$want" ]]; then
            printf '%s\n' "$m"
            return 0
        fi
    done < <(_glot_delegates_list "$delegate")

    return 1
}

# _glot_profile_line <perfil> — fila del catálogo independiente del id de modelo.
_glot_profile_line() {
    local want="$1"

    _glot_models_list | awk -F'\t' -v want="$want" '$1 == want { print; exit }'
}

# _glot_prompt_profile <archivo> — fila del perfil que declara el frontmatter de la
# plantilla (`profile:`), resuelta contra el catálogo. Un perfil que no esté en el catálogo
# es un **dato que falta** (`1`), como un marcador sin resolver: nunca se inventa un
# esfuerzo ni un tope de créditos.
_glot_prompt_profile() {
    local file="$1"
    local model=""
    local row=""

    if ! model="$(_glot_prompt_field "$file" profile)"; then
        _glot_error "la plantilla no declara perfil / the template declares no profile: $(basename -- "$file")"
        _glot_info 'añade `profile: <perfil>` / add `profile: <profile>`'
        _glot_info 'mira el catálogo / check the catalogue: glot/data/models.tsv'
        return 1
    fi

    row="$(_glot_profile_line "$model")"
    if [[ -z "$row" ]]; then
        _glot_error "modelo sin perfil en el catálogo / model with no profile in the catalogue: $model"
        _glot_info 'mira el catálogo / check the catalogue: glot/data/models.tsv'
        _glot_info 'cobertura / coverage: glot doctor'
        return 1
    fi

    printf '%s\n' "$row"
}

# --- higiene y punteros (L7) -------------------------------------------------

# _glot_gitlink <raíz> <lenguaje> — SHA que el monorepo registra para ese submódulo. Se
# lee del árbol (`HEAD:<ruta>`) y no con `git rev-parse <ruta>`, que en la raíz devuelve
# la **ruta**, no el SHA. Es el mismo dato que mueve `git add <lenguaje>`.
_glot_gitlink() {
    git -C "$1" rev-parse -q --verify "HEAD:$2" 2>/dev/null || return 1
}

# _glot_cmd_status [lenguaje] — solo lectura: una línea por lenguaje registrado, con la
# rama del submódulo, el estado del puntero y el del árbol de trabajo. Sin resumen a
# propósito: los contadores son de `progress`, y `status` no muta nada ni necesita `-n`.
# Códigos: 0 siempre que se pueda leer; 1 si el lenguaje pedido no está registrado.
_glot_cmd_status() {
    local want="${1:-}"
    local root=""
    local lang=""
    local sub=""
    local branch=""
    local worktree=""
    local pointer=""
    local link=""
    local head=""
    local found=0

    root="$(_glot_repo_root)" || {
        _glot_error 'no se detectó la raíz del monorepo / monorepo root not detected'
        return 1
    }

    while IFS= read -r lang; do
        [[ -n "$lang" ]] || continue
        [[ -n "$want" && "$lang" != "$want" ]] && continue
        found=1
        sub="$root/$lang"

        # Sin clonar: el submódulo está registrado pero no inicializado (`-` en
        # `git submodule status`). No hay rama ni árbol que mirar.
        if [[ ! -e "$sub/.git" ]]; then
            printf '%s\t-\tuninitialised\t-\n' "$lang"
            continue
        fi

        branch="$(git -C "$sub" symbolic-ref --short -q HEAD || true)"
        worktree="clean"
        if [[ -n "$(git -C "$sub" status --porcelain 2>/dev/null || true)" ]]; then
            worktree="dirty"
        fi

        link="$(_glot_gitlink "$root" "$lang" || true)"
        head="$(git -C "$sub" rev-parse -q --verify HEAD 2>/dev/null || true)"
        if [[ -z "$link" ]]; then
            pointer="unknown"
        elif [[ -z "$head" ]]; then
            pointer="unknown"
        elif [[ "$link" == "$head" ]]; then
            pointer="ok"
        else
            pointer="differs"
        fi

        printf '%s\t%s\t%s\t%s\n' "$lang" "${branch:--}" "$pointer" "$worktree"
    done < <(_glot_gitmodules_list)

    if [[ -n "$want" && "$found" -eq 0 ]]; then
        _glot_error "lenguaje no registrado en .gitmodules / language not in .gitmodules: $want"
        return 1
    fi

    return 0
}

_glot_tracked_ignored() {
    git -C "$1" ls-files --cached --ignored --exclude-standard
}

_glot_cmd_artifacts() {
    local lang="${1:-}"
    local root="" sub="" files=""

    if (($# > 1)); then
        _glot_error 'uso / usage: glot artifacts [lenguaje|language]'
        return 2
    fi
    if [[ -z "$lang" ]]; then
        lang="$(_glot_state_get lang)" || {
            _glot_error 'falta el lenguaje del sprint / missing sprint language'
            return 1
        }
    fi
    root="$(_glot_repo_root)" || return 1
    if ! _glot_langs | grep -Fxq -- "$lang"; then
        _glot_error "lenguaje no registrado / unregistered language: $lang"
        return 1
    fi
    sub="$root/$lang"
    if [[ ! -e "$sub/.git" ]]; then
        _glot_error "submódulo sin inicializar / submodule not initialised: $lang"
        return 1
    fi
    if ! files="$(_glot_tracked_ignored "$sub")"; then
        _glot_error "no se pudieron leer los archivos versionados / cannot read tracked files: $lang"
        return 1
    fi
    _glot_info 'archivos versionados que coinciden con reglas ignore; son candidatos, no necesariamente artefactos / tracked files matching ignore rules; candidates, not necessarily artifacts'
    if [[ -n "$files" ]]; then
        printf '%s\n' "$files"
    else
        printf 'nothing\n'
    fi
}

# _glot_cmd_clean [lenguaje] [fase/módulo] — artefactos del módulo y `submodule sync`.
# Borra **solo** lo que el propio `.gitignore` del lenguaje declara como artefacto
# (`git clean -Xfd`, nunca `-x`: lo no rastreado y no ignorado es trabajo del autor) y
# solo dentro del directorio del módulo, así que no toca el monorepo ni `docs/`. Muta:
# `-n` es obligatorio y enseña exactamente qué se borraría. Apoyo a los pasos 5–6.
_glot_cmd_clean() {
    local target=""
    local lang=""
    local phase=""
    local module=""
    local root=""
    local sub=""
    local dir=""
    local dirty=""
    local removed=""

    target="$(_glot_exec_target "$@")" || return $?
    IFS=$'\t' read -r lang phase module <<<"$target"

    root="$(_glot_repo_root)" || {
        _glot_error 'no se detectó la raíz del monorepo / monorepo root not detected'
        return 1
    }

    sub="$root/$lang"
    if [[ ! -e "$sub/.git" ]]; then
        _glot_error "submódulo sin inicializar / submodule not initialised: $lang"
        _glot_info "prueba / try: git submodule update --init -- $lang"
        return 1
    fi

    dir="$(_glot_module_dir "$root" "$lang" "$phase" "$module")"
    if [[ ! -d "$dir" ]]; then
        _glot_error "el módulo no existe / module not found: $dir"
        _glot_info "sitúalo primero / place it first: glot use $lang $phase/$module"
        return 1
    fi

    if ((_glot_dry_run)); then
        printf 'git -C %s clean -Xfd\n' "$dir"
        printf 'git -C %s submodule sync -- %s\n' "$root" "$lang"
        return 0
    fi

    _glot_info "artefactos ignorados del módulo / ignored artefacts of the module: ${dir#"$root"/}"
    removed="$(git -C "$dir" clean -Xfd 2>&1 | sed 's/^Removing //' || true)"
    _glot_info "submódulo / submodule: git submodule sync -- $lang"
    git -C "$root" submodule sync -q -- "$lang" >/dev/null 2>&1 || _glot_warn 'git submodule sync falló / failed'

    if [[ -z "$removed" ]]; then
        printf 'nothing\n'
    else
        printf '%s\n' "$removed"
    fi

    return 0
}

# Los pushes y cambios de directorio permanecen bajo control del autor.
_glot_integrate_hint() {
    local sub="$1"
    local branch="$2"
    local lang="$3"
    local pm="$4"
    local current=""

    current="$(git -C "$sub" symbolic-ref --short -q HEAD 2>/dev/null || true)"
    if [[ -n "$branch" && "$current" != "$branch" ]]; then
        _glot_info 'activa primero la rama del sprint / first switch to the sprint branch:'
        _glot_info "  git -C $sub switch $branch"
    fi
    _glot_info 'publica la rama del sprint manualmente / publish the sprint branch manually:'
    if [[ -n "$branch" ]] &&
        git -C "$sub" rev-parse --abbrev-ref --symbolic-full-name "${branch}@{upstream}" >/dev/null 2>&1; then
        _glot_info "  git -C $sub push"
    else
        _glot_info "  git -C $sub push -u origin ${branch:-<rama>}"
    fi
    _glot_info "  glot integrate $lang $pm"
    _glot_info "  git -C $sub push origin main"
    _glot_info 'después, desde la raíz del monorepo / then, from the monorepo root:'
    _glot_info "  glot pointer $lang $pm && glot save 9 $lang $pm"
}

_glot_cmd_integrate() {
    local target="" lang="" phase="" module="" root="" sub="" branch="" current=""
    local dirty="" gitdir="" marker="" upstream="" ahead="" cwd="" sub_dir="" rc=0

    target="$(_glot_exec_target "$@")" || return $?
    IFS=$'\t' read -r lang phase module <<<"$target"
    if [[ "$(_glot_state_get lang 2>/dev/null || true)" != "$lang" ||
          "$(_glot_state_get phase 2>/dev/null || true)" != "$phase" ||
          "$(_glot_state_get module 2>/dev/null || true)" != "$module" ]]; then
        _glot_error 'el destino no coincide con el sprint guardado / target does not match the saved sprint'
        return 1
    fi
    branch="$(_glot_state_get branch)" || {
        _glot_error 'falta la rama del sprint / missing sprint branch'
        return 1
    }
    root="$(_glot_repo_root)" || return 1
    sub="$root/$lang"
    if [[ ! -e "$sub/.git" ]]; then
        _glot_error "submódulo sin inicializar / submodule not initialised: $lang"
        return 1
    fi
    if ! git -C "$sub" check-ref-format --branch "$branch" >/dev/null 2>&1 ||
        [[ "$branch" == main ]] ||
        ! git -C "$sub" show-ref --verify --quiet "refs/heads/$branch" ||
        ! git -C "$sub" show-ref --verify --quiet refs/heads/main; then
        _glot_error "faltan ramas locales válidas / valid local branches are required: main, $branch"
        return 1
    fi
    current="$(git -C "$sub" symbolic-ref --quiet --short HEAD)" || {
        _glot_error 'HEAD separado / detached HEAD'
        return 1
    }
    if [[ "$current" != "$branch" ]]; then
        _glot_error "la rama activa no es la del sprint / active branch is not the sprint branch: $current"
        return 1
    fi
    gitdir="$(git -C "$sub" rev-parse --absolute-git-dir)" || return 1
    for marker in MERGE_HEAD CHERRY_PICK_HEAD REVERT_HEAD rebase-merge rebase-apply; do
        if [[ -e "$gitdir/$marker" ]]; then
            _glot_error "operación Git en curso / Git operation in progress: $marker"
            return 1
        fi
    done
    if ! dirty="$(GIT_OPTIONAL_LOCKS=0 git -C "$sub" status --porcelain --untracked-files=normal --ignore-submodules=none)"; then
        _glot_error 'no se pudo leer el estado del submódulo / cannot read submodule status'
        return 1
    fi
    cwd="$(pwd -P)" || return 1
    sub_dir="$(cd -- "$sub" && pwd -P)" || return 1
    if [[ "$cwd" == "$sub_dir/"* ]]; then
        _glot_error 'sal del directorio interno antes de cambiar de rama / leave the inner directory before switching branches'
        _glot_info "cd $sub"
        return 1
    fi
    if [[ -n "$dirty" ]]; then
        _glot_error 'el submódulo tiene cambios sin confirmar / submodule has uncommitted changes'
        _glot_info "$dirty"
        _glot_info "diagnóstico de candidatos versionados / tracked candidates: glot artifacts $lang"
        return 1
    fi
    git -C "$sub" merge-base --is-ancestor "$branch" main || rc=$?
    if ((rc == 0)); then
        _glot_error 'la rama ya está integrada en main / branch is already integrated in main'
        return 1
    elif ((rc != 1)); then
        _glot_error 'no se pudo comparar la historia Git / cannot compare Git history'
        return 1
    fi
    if ! git -C "$sub" merge-base "$branch" main >/dev/null; then
        _glot_error 'las ramas no comparten una base / branches have no common base'
        return 1
    fi
    if ! git -C "$sub" var GIT_AUTHOR_IDENT >/dev/null 2>&1 ||
        ! git -C "$sub" var GIT_COMMITTER_IDENT >/dev/null 2>&1; then
        _glot_error 'falta identidad Git para el merge / Git identity is required for the merge'
        return 1
    fi
    if ! upstream="$(git -C "$sub" rev-parse --abbrev-ref --symbolic-full-name '@{upstream}' 2>/dev/null)"; then
        _glot_warn 'la rama no tiene upstream; publica manualmente antes de integrar / branch has no upstream; publish manually before integration'
        _glot_info "git -C $sub push -u origin $branch"
    elif ! ahead="$(git -C "$sub" rev-list --count "$upstream..$branch" 2>/dev/null)"; then
        _glot_warn 'no se pudo comparar la referencia upstream local / cannot compare the local upstream ref'
    elif [[ "$ahead" != 0 ]]; then
        _glot_warn "hay commits no reflejados en la referencia upstream local / commits not reflected in the local upstream ref: $ahead"
    fi
    if ((_glot_dry_run)); then
        printf 'git -C %q switch main\n' "$sub"
        printf 'git -C %q merge --no-ff -m %q %q\n' "$sub" "chore: sync ${module//_/ } module" "$branch"
        return 0
    fi
    if ! git -C "$sub" switch main >&2; then
        _glot_error 'no se pudo cambiar a main / cannot switch to main'
        return 1
    fi
    if ! git -C "$sub" merge --no-ff -m "chore: sync ${module//_/ } module" "$branch" >&2; then
        _glot_error 'merge sin completar; conserva y resuelve el estado Git manualmente / merge incomplete; preserve and resolve Git state manually'
        return 1
    fi
    _glot_info "sin push ni cambio de directorio / no push or directory change: git -C $sub push origin main"
    git -C "$sub" rev-parse HEAD
}

# _glot_cmd_pointer [lenguaje] [fase/módulo] — deja el puntero del submódulo listo para
# confirmar con `save 9`. **Prepara y no confirma**: comprueba que el commit está
# integrado en el `main` del submódulo (`fetch` explícito de `origin/main` y comparación
# con su punta, porque la regla del repositorio es no apuntar nunca a una rama de
# trabajo) y deja el gitlink añadido **en la rama activa** del monorepo. Desde la v1.3.0
# no abre ni publica rama propia: el gitlink pertenece al cierre que se está haciendo, y
# `save 9` es quien confirma (medido el 2026-09-26: el paso 8 abría otra rama con el sprint
# a medias). Idempotente: si el puntero ya apunta a ese commit imprime `nothing`.
# Códigos: 0 listo (o `nothing`) · 1 entorno o regla · 2 uso.
_glot_cmd_pointer() {
    local target=""
    local lang=""
    local phase=""
    local module=""
    local root=""
    local sub=""
    local current=""
    local link=""
    local head=""
    local sprint_branch=""
    local sprint_ahead=""

    target="$(_glot_exec_target "$@")" || return $?
    IFS=$'\t' read -r lang phase module <<<"$target"

    root="$(_glot_repo_root)" || {
        _glot_error 'no se detectó la raíz del monorepo / monorepo root not detected'
        return 1
    }

    sub="$root/$lang"
    if [[ ! -e "$sub/.git" ]]; then
        _glot_error "submódulo sin inicializar / submodule not initialised: $lang"
        _glot_info "prueba / try: git submodule update --init -- $lang"
        return 1
    fi

    link="$(_glot_gitlink "$root" "$lang" || true)"
    head="$(git -C "$sub" rev-parse -q --verify HEAD 2>/dev/null || true)"

    if [[ -z "$head" ]]; then
        _glot_error "no se pudo leer el HEAD del submódulo / cannot read the submodule HEAD: $lang"
        return 1
    fi

    # Antes de la idempotencia, y sin red: si la rama del sprint tiene commits que el
    # `main` del submódulo **no** tiene, el trabajo del módulo no está integrado. Medido el
    # 2026-09-28 en el laboratorio: volviendo a `main` sin fusionar, el puntero ya apuntaba
    # a ese commit y `pointer` respondía `nothing` con el trabajo entero fuera —seis commits
    # de módulo sin apuntar—. Con `main` por delante (la rama no aporta nada) no se bloquea:
    # ahí no hay trabajo que perder.
    sprint_branch=""
    if [[ "$(_glot_state_get lang 2>/dev/null || true)" == "$lang" &&
        "$(_glot_state_get module 2>/dev/null || true)" == "$module" ]]; then
        sprint_branch="$(_glot_state_get branch 2>/dev/null || true)"
    fi
    if [[ -n "$sprint_branch" && "$sprint_branch" != "main" ]] &&
        git -C "$sub" show-ref --verify --quiet "refs/heads/$sprint_branch" 2>/dev/null; then
        sprint_ahead="$(git -C "$sub" rev-list --count "main..$sprint_branch" 2>/dev/null || true)"
        sprint_ahead="${sprint_ahead:-0}"
        if [[ "$sprint_ahead" != "0" ]]; then
            _glot_error "la rama del sprint tiene trabajo que main no tiene / the sprint branch has work main does not: $sprint_branch"
            _glot_info "el puntero registra lo integrado, y ese trabajo no lo está / the pointer records integrated work, and that work is not"
            _glot_integrate_hint "$sub" "$sprint_branch" "$lang" "$phase/$module"
            return 1
        fi
    fi

    # Idempotencia primero, y sin red: si el monorepo ya apunta a ese commit no hay nada
    # que preparar, ni rama que abrir.
    if [[ "$link" == "$head" ]]; then
        _glot_info "el puntero ya apunta a ese commit / the pointer already points at that commit: ${head:0:7}"
        printf 'nothing\n'
        return 0
    fi

    if ((_glot_dry_run)); then
        printf 'git -C %s fetch -q origin main\n' "$sub"
        printf '# el HEAD del submódulo tiene que ser el de origin/main (regla de CONTRIBUTING.md)\n'
        printf '# the submodule HEAD must be the origin/main one (CONTRIBUTING.md rule)\n'
        printf 'git -C %s add -- %s\n' "$root" "$lang"
        printf '# sin rama propia: se prepara en la rama activa / no branch of its own: staged on the active branch\n'
        printf '# después / then: glot save 9 %s %s/%s\n' "$lang" "$phase" "$module"
        return 0
    fi

    _glot_info "integrado / integrated: git -C $sub fetch -q origin main"
    if ! git -C "$sub" fetch -q origin main 2>/dev/null; then
        _glot_error "no se pudo consultar origin/main del submódulo / cannot reach the submodule origin/main"
        _glot_info "el puntero solo apunta a lo integrado / the pointer only records integrated work"
        return 1
    fi

    current="$(git -C "$sub" symbolic-ref --short -q HEAD || true)"
    if [[ "$current" != "main" ]]; then
        _glot_error "el submódulo no está en main / the submodule is not on main: ${current:-detached}"
        _glot_info "no se apunta a una rama de trabajo / a working branch is never pointed at"
        _glot_integrate_hint "$sub" "$current" "$lang" "$phase/$module"
        return 1
    fi
    if [[ "$head" != "$(git -C "$sub" rev-parse -q --verify FETCH_HEAD 2>/dev/null || true)" ]]; then
        _glot_error "el commit del submódulo no es el de origin/main / the submodule commit is not the origin/main one"
        _glot_info "ponte al día antes de apuntar / catch up before pointing: git -C $sub pull --ff-only"
        return 1
    fi
    if [[ -n "$(git -C "$sub" status --porcelain 2>/dev/null || true)" ]]; then
        _glot_warn "el submódulo tiene trabajo sin confirmar / the submodule has uncommitted work"
        _glot_info "el commit apuntado es el integrado / the recorded commit is the integrated one"
    fi

    # La rama es la que ya está activa: el gitlink pertenece al cierre que se está
    # haciendo, así que `pointer` **no** abre ni publica rama propia (v1.3.0) y no hay
    # cambio de rama que proteger con reglas de suciedad: solo se añade el gitlink donde el
    # autor trabaja, y `save 9` confirma.
    current="$(git -C "$root" symbolic-ref --short -q HEAD || true)"
    _glot_info "rama del monorepo / monorepo branch: ${current:-detached}"

    if ! git -C "$root" add -- "$lang" 2>/dev/null; then
        _glot_error "no se pudo añadir el puntero / cannot stage the pointer: $lang"
        return 1
    fi

    _glot_info "puntero preparado / pointer staged: ${head:0:7}"
    _glot_info "confirma con / commit with: glot save 9 $lang $phase/$module"
    _glot_state_rewrite set target monorepo >/dev/null 2>&1 || true
    printf '%s\n' "${head:0:7}"
    return 0
}

# --- creación y registro (L5) ------------------------------------------------

# Solo se retira Git generado cuando su estructura vacía es reconocible.
_glot_remove_generated_git() {
    local dir="$1" dry_run="${2:-0}" gitdir="$1/.git" path="" key="" keys="" entries="" objects="" remotes=""
    [[ -e "$gitdir" || -L "$gitdir" ]] || return 0
    if [[ -L "$dir" || "$(cd -- "$dir" && pwd -P)" != "$dir" || -L "$gitdir" || ! -d "$gitdir" ]]; then
        _glot_error "Git generado no es directorio seguro / generated Git is not a safe directory: $gitdir"
        return 1
    fi
    if [[ ! -d "$gitdir/objects" || ! -d "$gitdir/refs" ]] ||
        ! entries="$(find "$gitdir" ! -type d ! -type f -print -quit)" ||
        ! objects="$(find "$gitdir/objects" "$gitdir/refs" -type f -print -quit)" ||
        ! remotes="$(git -C "$dir" remote)" ||
        ! keys="$(git -C "$dir" config --local --name-only --list)"; then
        _glot_error "no se pudo inspeccionar Git generado / could not inspect generated Git: $gitdir"
        return 1
    fi
    if [[ -e "$gitdir/index" || -e "$gitdir/packed-refs" || -n "$entries" || -n "$objects" || -n "$remotes" ]] ||
        ! git -C "$dir" symbolic-ref -q HEAD >/dev/null ||
        [[ "$(git -C "$dir" rev-parse --is-inside-work-tree)" != true ]] ||
        [[ "$(git -C "$dir" rev-parse --show-toplevel)" != "$dir" ]]; then
        _glot_error "Git generado contiene datos propios; no se elimina / generated Git contains authored data; not removed: $gitdir"
        return 1
    fi
    while IFS= read -r key; do
        case "$key" in
            core.repositoryformatversion|core.filemode|core.bare|core.logallrefupdates) ;;
            *) _glot_error "configuración Git no reconocida / unrecognized Git configuration: $key"; return 1 ;;
        esac
    done <<<"$keys"
    entries="$(find "$gitdir" -type f -print)" || {
        _glot_error "no se pudo inspeccionar Git generado / could not inspect generated Git: $gitdir"
        return 1
    }
    while IFS= read -r path; do
        case "${path#"$gitdir"/}" in
            HEAD|config|description|info/exclude|hooks/*.sample) ;;
            *) _glot_error "metadato Git no reconocido / unrecognized Git metadata: $path"; return 1 ;;
        esac
    done <<<"$entries"
    if ((dry_run)); then
        _glot_info "scaffold: retirar Git generado si es seguro / remove generated Git if safe: $gitdir"
        return 0
    fi
    _glot_info "retirar Git generado / remove generated Git: $gitdir"
    rm -rf -- "$gitdir"
}

# _glot_cmd_new [lenguaje] [fase/módulo] — la carpeta del módulo y, si el lenguaje trae
# herramienta que además la genera, el avance de antemano con ella (v2). Ejecuta las filas
# `phase=new` de `data/init_sequences.tsv` respetando su `cwd`: lo mínimo es crear la
# carpeta del módulo. La estructura idiomática la completa `scaffold` (paso 4a).
# No escribe la suite —eso es el encargo `suite`— y no confirma nada: eso es `save`.
# El directorio del módulo lo prepara `use`; si no está, `new` no lo inventa.
# Códigos: 0 correcto · 1 entorno o catálogo incompleto · 2 uso · 4 el inicializador falló.
_glot_cmd_new() {
    local target=""
    local lang=""
    local phase=""
    local module=""
    local root=""
    local dir=""
    local kind=""
    local cmd=""
    local rc=0
    local seq=""
    local steps=""
    local order=""
    local workdir=""
    local mode=""
    local command=""
    local answers=""
    local complete=""
    local step_dir=""
    local step_mode=""
    local step_cmd=""
    local step_answers=""
    local step_complete=""

    target="$(_glot_exec_target "$@")" || return $?
    IFS=$'\t' read -r lang phase module <<<"$target"

    root="$(_glot_repo_root)" || {
        _glot_error 'no se detectó la raíz del monorepo / monorepo root not detected'
        return 1
    }

    kind="$(_glot_init_kind "$lang")" || {
        _glot_error "lenguaje fuera del catálogo de datos / language missing from the data catalogue: $lang"
        _glot_info 'revisa / check: glot doctor'
        return 1
    }

    dir="$(_glot_module_dir "$root" "$lang" "$phase" "$module")"
    if [[ ! -d "$dir" ]]; then
        _glot_error "el módulo no existe / module not found: $dir"
        _glot_info "sitúalo primero / place it first: glot use $lang $phase/$module"
        return 1
    fi

    # El tipo manda: sin inicializador validado no se adivina nada.
    case "$kind" in
        tool | manual) ;;
        deferred)
            _glot_info "sin inicializador validado para $lang / no verified initializer for $lang"
            _glot_info "lo escribe el agente / the agent writes it: glot prompt scaffold $lang $phase/$module"
            printf 'skipped\n'
            return 0
            ;;
        *)
            _glot_error "tipo de inicialización desconocido / unknown initialisation kind: $kind ($lang)"
            return 1
            ;;
    esac

    # La secuencia sale de `init_sequences.tsv`: las filas de la fase `new` con su
    # directorio de trabajo. La fase `scaffold` la cubre el verbo `scaffold` (paso 4a).
    seq="$(_glot_init_sequence "$lang" new)" || {
        _glot_error "catálogo de inicialización mal formado / malformed initialisation catalogue: $lang"
        _glot_info 'revisa / check: glot/data/init_sequences.tsv'
        return 1
    }
    # v2: `init_sequences.tsv` es la única fuente del esqueleto. Sin filas `new` el
    # catálogo está incompleto y no se adivina: la carpeta no se crea a ciegas.
    if [[ -z "$seq" ]]; then
        _glot_error "el catálogo no trae pasos \`new\` / no \`new\` steps in the catalogue: $lang"
        _glot_info 'revisa / check: glot/data/init_sequences.tsv'
        return 1
    fi

    # Plan: cada paso con su directorio de trabajo (`module` o `phase`), su modo y lo
    # que queda por completar. La secuencia la declara `init_sequences.tsv` (fase `new`).
    while IFS=$'\t' read -r order workdir mode command answers complete; do
            [[ -n "$order" ]] || continue
            step_dir="$dir"
            [[ "$workdir" == "phase" ]] && step_dir="$root/$lang/core/$phase"
            # Las filas `manual` no llevan comando (`-`): lo que se anuncia es lo que queda
            # por completar, expandido, y nunca se ejecuta.
            if [[ "$mode" == "manual" ]]; then
                step_cmd="$(_glot_expand_command "$step_dir" "$module" "$complete")" || return 1
            else
                step_cmd="$(_glot_expand_command "$step_dir" "$module" "$command")" || return 1
            fi
            steps+="$step_dir"$'\t'"$mode"$'\t'"$step_cmd"$'\t'"$answers"$'\t'"$complete"$'\n'
    done <<<"$seq"

    # Ensayo: el plan, sin tocar el disco.
    if ((_glot_dry_run)); then
        while IFS=$'\t' read -r step_dir step_mode step_cmd step_answers step_complete; do
            [[ -n "$step_dir" ]] || continue
            if [[ "$step_mode" == "manual" ]]; then
                printf '# manual (lo hace el autor / the author does it): %s\n' "$step_cmd"
                continue
            fi
            printf 'cd %s && %s\n' "$step_dir" "$step_cmd"
            [[ "$step_mode" == "expect" ]] && printf '# expect: %s\n' "$step_answers"
        done <<<"$steps"
        printf '# retirar Git generado en %s/.git si es seguro / remove generated Git if safe\n' "$dir"
        [[ "$kind" == "manual" ]] && printf '# el manifiesto y la suite son del encargo / manifest and suite belong to the request\n'
        _glot_init_completion_report "$steps" "$module"
        printf '%s\n' "$dir"
        return 0
    fi

    # El directorio del módulo lo deja vacío `use`. Con contenido, el esqueleto ya
    # está hecho: no se pisa nada (misma política que `use` con un módulo existente).
    if [[ -e "$dir/.git" || -L "$dir/.git" ]]; then
        _glot_error "Git anidado preexistente: no se elimina sin verificar su origen / pre-existing nested Git: not removed without provenance: $dir/.git"
        return 4
    fi
    if [[ -n "$(ls -A -- "$dir" 2>/dev/null)" ]]; then
        _glot_warn "el módulo ya tiene contenido, no se genera esqueleto / module already has content, no scaffolding: $dir"
        printf '%s\n' "$dir"
        return 0
    fi

    while IFS=$'\t' read -r step_dir step_mode step_cmd step_answers step_complete; do
        [[ -n "$step_dir" ]] || continue

        # Un generador que crea la carpeta por su cuenta (directorio de trabajo =
        # fase) choca con la carpeta vacía que dejó `use`: se retira antes.
        if [[ "$step_dir" != "$dir" && -d "$dir" && -z "$(ls -A -- "$dir" 2>/dev/null)" ]]; then
            rmdir -- "$dir" 2>/dev/null || true
        fi

        if [[ "$step_mode" == "manual" ]]; then
            _glot_info "manual (lo hace el autor / the author does it): $step_cmd"
            continue
        fi

        _glot_info "new: $step_cmd"
        rc=0
        case "$step_mode" in
            run)
                (cd -- "$step_dir" && eval "$step_cmd") </dev/null 1>&2 || rc=$?
                ;;
            expect)
                (cd -- "$step_dir" && _glot_expect_run "$step_cmd" "$step_answers") </dev/null 1>&2 || rc=$?
                ;;
            *)
                _glot_error "modo de inicialización desconocido / unknown initialisation mode: $step_mode ($lang)"
                return 1
                ;;
        esac

        if ((rc != 0)); then
            _glot_warn "new falló / failed: $lang $phase/$module (código / code $rc)"
            _glot_info "el directorio queda como está / the directory is left as it is: $dir"
            return 4
        fi
    done <<<"$steps"

    _glot_remove_generated_git "$dir" || return 4

    if [[ "$kind" == "manual" ]]; then
        _glot_info "estructura manual creada / manual layout created: $dir"
        _glot_info "continúa con / continue with: glot scaffold $lang $phase/$module"
    fi

    _glot_init_completion_report "$steps" "$module"

    printf '%s\n' "$dir"
    return 0
}

# _glot_cmd_scaffold [lenguaje] [fase/módulo] — completa el esqueleto que `new` deja a
# medias: asigna el framework de pruebas, enlaza proyectos entre sí, limpia los ficheros
# de plantilla, renombra a las convenciones del lenguaje y crea los ficheros vacíos que el
# repositorio exige, incluido `.gitignore` sin sobrescribir uno existente. Lee las filas
# `phase=scaffold` de `data/init_sequences.tsv`, en orden, y corre desde el directorio del
# módulo; las filas `mode=manual` no se ejecutan. Si quedan pasos de análisis o completado,
# indica el encargo `scaffold`. No escribe la suite —eso es `suite`— ni confirma nada (`save`).
# Códigos: 0 correcto (o sin filas) · 1 entorno o catálogo mal formado · 2 uso · 4 un paso falló.
_glot_cmd_scaffold() {
    local target=""
    local lang=""
    local phase=""
    local module=""
    local root=""
    local dir=""
    local seq=""
    local steps=""
    local order=""
    local workdir=""
    local mode=""
    local command=""
    local answers=""
    local complete=""
    local step_dir=""
    local step_mode=""
    local step_cmd=""
    local step_answers=""
    local step_complete=""
    local delegate_needed=0
    local needs_module_gitignore=1
    local rc=0

    target="$(_glot_exec_target "$@")" || return $?
    IFS=$'\t' read -r lang phase module <<<"$target"

    root="$(_glot_repo_root)" || {
        _glot_error 'no se detectó la raíz del monorepo / monorepo root not detected'
        return 1
    }

    dir="$(_glot_module_dir "$root" "$lang" "$phase" "$module")"
    if [[ ! -d "$dir" ]]; then
        _glot_error "el módulo no existe / module not found: $dir"
        _glot_info "prepáralo primero / prepare it first: glot new $lang $phase/$module"
        return 1
    fi

    if [[ -L "$dir/.gitignore" || ( -e "$dir/.gitignore" && ! -f "$dir/.gitignore" ) ]]; then
        _glot_error "ruta .gitignore no segura / unsafe .gitignore path: $dir/.gitignore"
        return 4
    fi

    seq="$(_glot_init_sequence "$lang" scaffold)" || {
        _glot_error "catálogo de inicialización mal formado / malformed initialisation catalogue: $lang"
        _glot_info 'revisa / check: glot/data/init_sequences.tsv'
        return 1
    }

    if [[ -e "$dir/.git" || -L "$dir/.git" ]]; then
        if ! _glot_remove_generated_git "$dir" "$_glot_dry_run"; then
            _glot_error "Git anidado preexistente: no se elimina sin verificar su origen / pre-existing nested Git: not removed without provenance: $dir/.git"
            return 4
        fi
    fi

    # Sin filas de `scaffold` no hay nada que completar: se dice por stderr y se imprime
    # el directorio, que es lo que la capa cargable usa para dejar al autor dentro.
    if [[ -z "$seq" ]]; then
        _glot_info "sin pasos de scaffold / no scaffold steps: $lang"
        printf '%s\n' "$dir"
        return 0
    fi

    if [[ -s "$dir/.gitignore" ]]; then
        needs_module_gitignore=0
    elif [[ "$lang" == julia && -s "$root/$lang/.gitignore" && ! -L "$root/$lang/.gitignore" ]]; then
        needs_module_gitignore=0
    else
        delegate_needed=1
    fi

    while IFS=$'\t' read -r order workdir mode command answers complete; do
        [[ -n "$order" ]] || continue
        step_dir="$dir"
        [[ "$workdir" == "phase" ]] && step_dir="$root/$lang/core/$phase"
        if [[ "$mode" == "manual" || ( -n "$complete" && "$complete" != "-" ) ]]; then
            delegate_needed=1
        fi
        if [[ "$mode" == "manual" ]]; then
            step_cmd="$(_glot_expand_command "$step_dir" "$module" "$complete")" || return 1
        else
            step_cmd="$(_glot_expand_command "$step_dir" "$module" "$command")" || return 1
        fi
        steps+="$step_dir"$'\t'"$mode"$'\t'"$step_cmd"$'\t'"$answers"$'\t'"$complete"$'\n'
    done <<<"$seq"

    if ((_glot_dry_run)); then
        while IFS=$'\t' read -r step_dir step_mode step_cmd step_answers step_complete; do
            [[ -n "$step_dir" ]] || continue
            if [[ "$step_mode" == "manual" ]]; then
                printf '# manual (lo hace el autor / the author does it): %s\n' "$step_cmd"
                continue
            fi
            printf 'cd %s && %s\n' "$step_dir" "$step_cmd"
            [[ "$step_mode" == "expect" ]] && printf '# expect: %s\n' "$step_answers"
        done <<<"$steps"
        if ((needs_module_gitignore)); then
            printf 'cd %s && { test -e .gitignore || touch .gitignore; }  # preserves existing contents\n' "$dir"
        fi
        if ((delegate_needed)); then
            _glot_info "para completar el análisis del paso 4a, ejecuta / to complete step 4a analysis, run: glot prompt scaffold $lang $phase/$module"
        fi
        printf '%s\n' "$dir"
        return 0
    fi

    while IFS=$'\t' read -r step_dir step_mode step_cmd step_answers step_complete; do
        [[ -n "$step_dir" ]] || continue

        if [[ "$step_mode" == "manual" ]]; then
            _glot_info "manual (lo hace el autor / the author does it): $step_cmd"
            continue
        fi

        _glot_info "scaffold: $step_cmd"
        rc=0
        case "$step_mode" in
            run)
                (cd -- "$step_dir" && eval "$step_cmd") </dev/null 1>&2 || rc=$?
                ;;
            expect)
                (cd -- "$step_dir" && _glot_expect_run "$step_cmd" "$step_answers") </dev/null 1>&2 || rc=$?
                ;;
            *)
                _glot_error "modo de inicialización desconocido / unknown initialisation mode: $step_mode ($lang)"
                return 1
                ;;
        esac

        if ((rc != 0)); then
            _glot_warn "scaffold falló / failed: $lang $phase/$module (código / code $rc)"
            _glot_info "el directorio queda como está / the directory is left as it is: $dir"
            return 4
        fi
    done <<<"$steps"

    if ((needs_module_gitignore)); then
        _glot_info "scaffold: garantizar .gitignore / ensure .gitignore"
        { [[ -f "$dir/.gitignore" && ! -L "$dir/.gitignore" ]] || (set -C; : > "$dir/.gitignore"); } || {
            _glot_error "no se pudo crear .gitignore / could not create .gitignore: $dir"
            return 4
        }
    fi

    _glot_init_completion_report "$steps" "$module"
    if ((delegate_needed)); then
        _glot_info "para completar el análisis del paso 4a, ejecuta / to complete step 4a analysis, run: glot prompt scaffold $lang $phase/$module"
    fi

    printf '%s\n' "$dir"
    return 0
}

# _glot_cmd_save <paso|alias> [lenguaje] [fase/módulo] — commit guiado con la
# convención del repositorio. El mensaje no se escribe a mano: sale del catálogo de
# commits (`data/commits.tsv`), que es la tabla del sprint puesta en datos. El ámbito
# del paso decide dónde y **qué** se añade (L7): el submódulo completo para los pasos
# del submódulo, y solo las rutas del paso —el submódulo del puntero; roadmap,
# checklist y evidencia del cierre— para los del monorepo. No hace push.
# Códigos: 0 confirmado (o `nothing`) · 1 entorno · 2 uso · 3 no se pudo escribir.
_glot_cmd_save() {
    local step="${1:-}"
    local target=""
    local lang=""
    local phase=""
    local module=""
    local root=""
    local repo=""
    local folder=""
    local scope=""
    local msg=""
    local porcelain=""
    local candidates=""
    local outside=""
    local branch=""
    local state_branch=""
    local sha=""
    local path=""
    local stage_err=""
    local commit_err=""
    local paths=""
    local cause=""
    local sprint_branch=""
    local sprint_ahead=""
    local -a add=()
    local -a rest=()
    local -a commit_args=()

    if [[ -z "$step" ]]; then
        _glot_error 'falta el paso del sprint / missing sprint step'
        _glot_info 'uso / usage: glot save <paso|alias> [lenguaje] [fase/módulo]'
        # Dato para el autor y para el autocompletado: **todos** los pasos, también los
        # del monorepo (9 y 10), que se confirman con este mismo verbo desde la raíz.
        _glot_commits_list 2>/dev/null || true
        return 2
    fi
    shift

    # `--cause "<texto>"`: el registro del retrabajo. En el paso de corrección es
    # obligatoria (más abajo) y viaja como segundo `-m` del commit: un commit de corrección
    # sin causa deja fuera justo lo que hay que saber la próxima vez. Desde la v1.5.0 la
    # opción va en inglés —como el resto del CLI— y `--causa` se acepta como alias.
    #
    # `--cause "<text>"`: the rework record. It is required in the correction step (below)
    # and travels as the commit's second `-m`. Since v1.5.0 the option is English —like the
    # rest of the CLI— and `--causa` is accepted as an alias.
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --cause | --causa)
                if [[ $# -lt 2 ]]; then
                    _glot_error "falta el texto de $1 / missing $1 text"
                    return 2
                fi
                cause="$2"
                shift 2
                ;;
            --cause=* | --causa=*)
                cause="${1#*=}"
                shift
                ;;
            *)
                rest+=("$1")
                shift
                ;;
        esac
    done
    set -- ${rest[@]+"${rest[@]}"}

    target="$(_glot_exec_target "$@")" || return $?
    IFS=$'\t' read -r lang phase module <<<"$target"

    if ! _glot_commit_line "$step" >/dev/null; then
        _glot_error "paso desconocido / unknown step: $step"
        _glot_info 'mira el catálogo / check the catalogue: glot/data/commits.tsv'
        return 2
    fi

    scope="$(_glot_commit_field "$step" 3)"

    msg="$(_glot_expand_state "$lang" "$phase" "$module" "$(_glot_commit_field "$step" 4)")" || return $?

    # Los pasos de retrabajo (correct 4e, fix 5b, refactor 5c) exigen su causa. `save` la toma
    # de `--cause` y, si no, de la clave de estado `cause`, que el propio encargo deja puesta
    # con `glot set cause "…"` (v1.6.0): así no queda ningún fichero de trabajo en el módulo.
    # La causa es el registro del retrabajo, y el único sitio donde queda por qué se corrige
    # lo que ya se había confirmado.
    case "$step" in
        4e | correct | 5b | fix | 5c | refactor)
            if [[ -z "$cause" ]]; then
                cause="$(_glot_state_get cause 2>/dev/null || true)"
            fi
            if [[ -z "$cause" ]]; then
                _glot_error 'el retrabajo necesita su causa / the rework needs its cause'
                _glot_info 'el encargo la deja en el estado / the request leaves it in the state: glot set cause "<…>"'
                _glot_info "o pásala / or pass it: glot save $step --cause \"<qué falló y por qué>\" [lenguaje] [fase/módulo]"
                return 2
            fi
            ;;
    esac

    root="$(_glot_repo_root)" || {
        _glot_error 'no se detectó la raíz del monorepo / monorepo root not detected'
        return 1
    }

    # Ámbito (L7): los pasos del monorepo también se confirman aquí, y cada uno añade
    # **solo sus rutas** —el submódulo del puntero, o el roadmap, el checklist y la
    # evidencia del cierre— en vez de un `add -A` en la raíz, que barrería el trabajo de
    # otros sprints. `save` sigue **sin hacer push**: eso es del autor.
    if [[ "$scope" == "submodule" ]]; then
        repo="$root/$lang"
        if [[ ! -e "$repo/.git" ]]; then
            _glot_error "submódulo sin inicializar / submodule not initialised: $lang"
            _glot_info "prueba / try: git submodule update --init -- $lang"
            return 1
        fi
        add=(-A)
        branch="$(git -C "$repo" symbolic-ref --short -q HEAD || true)"
        state_branch="$(_glot_state_get branch 2>/dev/null || true)"
        if [[ -n "$state_branch" && -n "$branch" && "$state_branch" != "$branch" ]]; then
            _glot_warn "la rama del sprint no es la activa / the sprint branch is not the active one"
            _glot_info "estado / state: $state_branch; activa / active: $branch"
        fi
    else
        repo="$root"
        case "$step" in
            9 | pointer)
                paths=" $lang"
                ;;
            10 | close)
                paths=" docs/ROADMAP.md docs/ROADMAP_UPDATE_CHECKLIST.md docs/evidence/$phase/$module"
                ;;
            *)
                _glot_error "paso del monorepo sin rutas declaradas / monorepo step with no declared paths: $step"
                _glot_info 'mira el catálogo / check the catalogue: glot/data/commits.tsv'
                return 1
                ;;
        esac
        # Solo las rutas que existen: un pathspec inexistente hace fallar `git add`. El
        # `--` va una sola vez, delante de todas.
        add=(--)
        for path in $paths; do
            [[ -e "$root/$path" ]] && add+=("$path")
        done
        if [[ "${#add[@]}" -le 1 ]]; then
            _glot_warn "no hay nada que confirmar / nothing to commit: $step"
            printf 'nothing\n'
            return 0
        fi
    fi

    # El estado sucio se lee sobre lo que el paso va a añadir: el submódulo entero, o las
    # rutas del monorepo. (`-A` es una opción de `git add`, no un pathspec: al leer el
    # estado del submódulo se pregunta por todo el repositorio.)
    if [[ "$scope" == "submodule" ]]; then
        porcelain="$(git -C "$repo" status --porcelain 2>/dev/null || true)"
    else
        porcelain="$(git -C "$repo" status --porcelain -- "${add[@]}" 2>/dev/null || true)"
    fi
    if [[ -z "$porcelain" ]]; then
        _glot_warn "no hay nada que confirmar / nothing to commit: ${lang:-$step}"
        printf 'nothing\n'
        return 0
    fi

    # Hallazgos del estado sucio: se nombran antes de confirmar, sin bloquear. En el
    # submódulo se avisa de lo que entra de fuera del módulo; en el monorepo, de lo que
    # entra de fuera de las rutas del paso.
    if [[ "$scope" == "submodule" ]]; then
        if ! candidates="$(_glot_tracked_ignored "$repo")"; then
            _glot_warn 'no se pudieron buscar archivos versionados ignorados / cannot check tracked ignored files'
        elif [[ -n "$candidates" ]]; then
            _glot_warn "hay archivos versionados que coinciden con ignore / tracked files match ignore rules: glot artifacts $lang"
        fi
        folder="$(_glot_module_folder "$root" "$lang" "$phase" "$module" || printf '%s' "$module")"
        outside="$(printf '%s\n' "$porcelain" | grep -vE "core/$phase/$folder(/|\$)" || true)"
        if [[ -n "$outside" ]]; then
            _glot_warn "hay cambios fuera del módulo que también entran / there are changes outside the module that go in too"
            printf '%s\n' "$outside" | sed 's/^/  /' >&2
        fi
    else
        _glot_info "entra / goes in:"
        printf '%s\n' "$porcelain" | sed 's/^/  /' >&2
    fi

    if ((_glot_dry_run)); then
        printf 'git -C %s add %s\n' "$repo" "${add[*]}"
        if [[ -n "$cause" ]]; then
            printf "git -C %s commit -m '%s' -m '%s'\n" "$repo" "$msg" "$cause"
        else
            printf "git -C %s commit -m '%s'\n" "$repo" "$msg"
        fi
        return 0
    fi

    _glot_info "save: $msg"

    if ! stage_err="$(git -C "$repo" add "${add[@]}" 2>&1)"; then
        _glot_error "no se pudo preparar el índice / cannot stage: $repo"
        [[ -n "$stage_err" ]] && _glot_info "$stage_err"
        return 3
    fi

    commit_args=(-q -m "$msg")
    [[ -n "$cause" ]] && commit_args+=(-m "$cause")
    if ! commit_err="$(git -C "$repo" commit "${commit_args[@]}" 2>&1)"; then
        _glot_error "no se pudo confirmar / cannot commit: $lang $phase/$module"
        [[ -n "$commit_err" ]] && _glot_info "$commit_err"
        return 4
    fi

    sha="$(git -C "$repo" rev-parse --short HEAD)"
    printf '%s\n' "$sha"
    # La causa ya cumplió: se retira del estado para que no se cuele en el commit siguiente.
    case "$step" in
        4e | correct | 5b | fix | 5c | refactor)
            _glot_state_rewrite unset cause >/dev/null 2>&1 || true
            ;;
    esac
    _glot_info "sin push / no push"
    # El paso 7 y el 8 son los últimos del submódulo: lo que sigue ya es del monorepo.
    # Si la rama aún no está contenida en main, el autor publica y ejecuta la
    # integración local explícita antes de mover el puntero.
    case "$step" in
        7 | 8 | docs-module | docs-language)
            if [[ "$scope" == "submodule" ]]; then
                sprint_branch="$(_glot_state_get branch 2>/dev/null || true)"
                if [[ -n "$sprint_branch" && "$sprint_branch" != "main" ]] &&
                    ! git -C "$repo" merge-base --is-ancestor "$sprint_branch" main 2>/dev/null; then
                    _glot_integrate_hint "$repo" "$sprint_branch" "$lang" "$phase/$module"
                fi
            fi
            # La integración se hace desde la raíz del lenguaje, que es donde `save` deja al
            # autor con la capa cargable. En modo programa se recuerda el `cd`.
            if [[ -z "${GLOT_LOADED:-}" ]]; then
                _glot_info "la integración se hace desde la raíz del lenguaje / integration runs from the language root: cd $repo"
            fi
            ;;
    esac
    return 0
}

# --- evidencia y cierre (L6) -------------------------------------------------

# _glot_evidence_dir <raíz> <fase> <módulo> — carpeta de la evidencia del sprint.
# Vive en el monorepo, junto al checklist y al roadmap que cierra `close`: el acta es
# el registro del cierre, no un artefacto del lenguaje.
_glot_evidence_dir() {
    printf '%s/docs/evidence/%s/%s\n' "$1" "$2" "$3"
}

# _glot_evidence_file <raíz> <fase> <módulo> <lenguaje> — acta de evidencia del sprint.
_glot_evidence_file() {
    printf '%s/%s.md\n' "$(_glot_evidence_dir "$1" "$2" "$3")" "$4"
}

# _glot_evidence_field <archivo> <clave> — campo del bloque de máquina del acta. El
# bloque es un comentario HTML: no se ve al renderizar y se lee con una línea de grep,
# así que `close` comprueba la evidencia sin interpretar markdown.
_glot_evidence_field() {
    local file="$1"
    local key="$2"
    local line=""

    [[ -r "$file" ]] || return 1

    while IFS= read -r line; do
        if [[ "$line" == "$key="* ]]; then
            printf '%s\n' "${line#"$key"=}"
            return 0
        fi
    done <"$file"

    return 1
}

# _glot_cmd_evidence [lenguaje] [fase/módulo] — ejecuta la suite del módulo y su
# verificador y deja el **acta** con lo que pasó de verdad: la fecha, la rama, el
# commit del submódulo, si el árbol estaba sucio, el comando de cada uno, su salida
# tal cual y su código de salida. No interpreta ni resume: el acta es la evidencia, y
# se escribe aunque la suite esté en rojo (entonces devuelve `4`).
# Códigos: 0 verde · 1 entorno · 2 uso · 3 no se pudo escribir el acta · 4 en rojo.
_glot_cmd_evidence() {
    local target=""
    local lang=""
    local phase=""
    local module=""
    local root=""
    local sub=""
    local dir=""
    local spec=""
    local file=""
    local template=""
    local verify_template=""
    local cmd=""
    local verify_cmd=""
    local out_test=""
    local out_verify=""
    local test_rc=0
    local verify_rc=0
    local verdict="green"
    local branch=""
    local commit=""
    local dirty="no"
    local stamp=""
    local status=0

    target="$(_glot_exec_target "$@")" || return $?
    IFS=$'\t' read -r lang phase module <<<"$target"

    root="$(_glot_repo_root)" || {
        _glot_error 'no se detectó la raíz del monorepo / monorepo root not detected'
        return 1
    }

    sub="$root/$lang"
    dir="$(_glot_module_dir "$root" "$lang" "$phase" "$module")"
    if [[ ! -d "$dir" ]]; then
        _glot_error "el módulo no existe / module not found: $dir"
        _glot_info "sitúalo primero / place it first: glot use $lang $phase/$module"
        return 1
    fi

    template="$(_glot_lang_field "$lang" 3)" || {
        _glot_error "lenguaje fuera del catálogo de datos / language missing from the data catalogue: $lang"
        return 1
    }
    verify_template="$(_glot_lang_field "$lang" 4)" || verify_template="-"

    cmd="$(_glot_expand_command "$dir" "$module" "$template")" || return 1
    if [[ "$verify_template" != "-" ]]; then
        verify_cmd="$(_glot_expand_command "$dir" "$module" "$verify_template")" || return 1
    fi

    file="$(_glot_evidence_file "$root" "$phase" "$module" "$lang")"
    spec="$(_glot_spec_path "$root" "$phase" "$module" || true)"

    # Ensayo: el plan (dónde queda el acta y qué se ejecuta), sin tocar nada.
    if ((_glot_dry_run)); then
        printf 'cd %s && %s\n' "$dir" "$cmd"
        [[ -n "$verify_cmd" ]] && printf 'cd %s && %s\n' "$dir" "$verify_cmd"
        printf '# acta / record: %s\n' "$file"
        printf '%s\n' "$file"
        return 0
    fi

    branch="$(git -C "$sub" symbolic-ref --short -q HEAD || true)"
    commit="$(git -C "$sub" rev-parse --short HEAD 2>/dev/null || true)"
    if [[ -n "$(git -C "$sub" status --porcelain 2>/dev/null || true)" ]]; then
        dirty="yes"
    fi
    stamp="$(date -Iseconds)"

    _glot_info "evidence: $cmd"
    out_test="$( (cd -- "$dir" && eval "$cmd") 2>&1 )" || test_rc=$?
    if ((test_rc != 0)); then
        verdict="red"
        status=4
        _glot_warn "la suite está en rojo / the suite is red: $lang $phase/$module (código / code $test_rc)"
    fi

    if [[ -n "$verify_cmd" ]]; then
        _glot_info "evidence: $verify_cmd"
        out_verify="$( (cd -- "$dir" && eval "$verify_cmd") 2>&1 )" || verify_rc=$?
        if ((verify_rc != 0)); then
            verdict="red"
            status=4
            _glot_warn "el verificador tiene hallazgos / the verifier has findings: $lang (código / code $verify_rc)"
        fi
    fi

    if [[ "$dirty" == "yes" ]]; then
        _glot_warn 'el acta se escribe con el árbol sucio: la evidencia apunta al commit, no a lo que hay sin confirmar'
    fi

    if ! mkdir -p -- "$(_glot_evidence_dir "$root" "$phase" "$module")"; then
        _glot_error "no se pudo crear la carpeta de evidencia / cannot create the evidence directory"
        return 3
    fi

    if ! {
        printf '# Evidencia — %s %s/%s\n\n' "$lang" "$phase" "$module"
        printf '<!-- glot:evidence\n'
        printf 'lang=%s\n' "$lang"
        printf 'phase=%s\n' "$phase"
        printf 'module=%s\n' "$module"
        printf 'branch=%s\n' "${branch:-detached}"
        printf 'commit=%s\n' "${commit:--}"
        printf 'dirty=%s\n' "$dirty"
        printf 'date=%s\n' "$stamp"
        printf 'test_exit=%s\n' "$test_rc"
        printf 'test_cmd=%s\n' "$cmd"
        printf 'verify_exit=%s\n' "$([[ -n "$verify_cmd" ]] && printf '%s' "$verify_rc" || printf '-')"
        [[ -n "$verify_cmd" ]] && printf 'verify_cmd=%s\n' "$verify_cmd"
        printf 'verdict=%s\n' "$verdict"
        printf '%s\n\n' '-->'
        printf '| Dato | Valor |\n|------|-------|\n'
        printf '| Lenguaje / Language | `%s` |\n' "$lang"
        printf '| Fase y módulo / Phase and module | `%s/%s` |\n' "$phase" "$module"
        printf '| Especificación / Specification | `%s` |\n' "${spec:--}"
        printf '| Rama / Branch | `%s` |\n' "${branch:-detached}"
        printf '| Commit del submódulo / Submodule commit | `%s` |\n' "${commit:--}"
        printf '| Árbol / Tree | %s |\n' "$([[ "$dirty" == "yes" ]] && printf 'sucio / dirty' || printf 'limpio / clean')"
        printf '| Fecha / Date | `%s` |\n' "$stamp"
        printf '\n## Suite de pruebas / Test suite\n\n'
        printf '````text\n$ %s\n%s\n````\n' "$cmd" "${out_test:-(sin salida / no output)}"
        printf '\n## Verificador / Verifier\n\n'
        if [[ -n "$verify_cmd" ]]; then
            printf '````text\n$ %s\n%s\n````\n' "$verify_cmd" "${out_verify:-(sin salida / no output)}"
        else
            printf 'Sin verificador para `%s` / no verifier for `%s`.\n' "$lang" "$lang"
        fi
        printf '\n## Veredicto / Verdict\n\n'
        printf '**%s** — `test` en `%s`' "$([[ "$verdict" == "green" ]] && printf 'verde / green' || printf 'rojo / red')" "$test_rc"
        if [[ -n "$verify_cmd" ]]; then
            printf ' y `verify` en `%s`' "$verify_rc"
        fi
        printf '.\n'
    } >"$file"; then
        _glot_error "no se pudo escribir el acta / cannot write the record: $file"
        return 3
    fi

    printf '%s\n' "$file"
    _glot_info "acta escrita / record written: $verdict"
    return "$status"
}

# _glot_display_file — tabla lenguaje → nombre de presentación, que es el que usa el
# roadmap (`php` → `PHP`, `tcl-tk` → `Tcl/Tk`) y el que fija el orden de sus listas.
_glot_display_file() {
    local dir=""

    for dir in "$GLOT_SCRIPT_DIR/data" "$GLOT_SCRIPT_DIR/../data"; do
        if [[ -r "$dir/display.tsv" ]]; then
            printf '%s\n' "$dir/display.tsv"
            return 0
        fi
    done

    return 1
}

# _glot_display_name <lenguaje> — nombre de presentación del roadmap.
_glot_display_name() {
    local file=""
    local line=""

    file="$(_glot_display_file)" || return 1

    while IFS= read -r line; do
        [[ -z "$line" ]] && continue
        if [[ "${line%%$'\t'*}" == "$1" ]]; then
            printf '%s\n' "${line#*$'\t'}"
            return 0
        fi
    done <"$file"

    return 1
}

# _glot_display_sort <tabla> — ordena los nombres que llegan por stdin en el orden del
# roadmap. La tabla se recorre una vez: su número de línea es la posición.
_glot_display_sort() {
    awk -F'\t' 'NR == FNR { pos[$2] = NR; next } $0 in pos { print pos[$0] "\t" $0 }' \
        "$1" - | LC_ALL=C sort -n | cut -f2-
}

# _glot_roadmap_module_line <raíz> <fase> <módulo> — línea del módulo en el roadmap.
_glot_roadmap_module_line() {
    local file="$1/docs/ROADMAP.md"
    local line=""

    [[ -r "$file" ]] || return 1

    line="$(grep -m1 -E "^core\\.$2\\.$3([[:space:]]|$)" "$file" || true)"
    [[ -n "$line" ]] || return 1

    printf '%s\n' "$line"
}

# _glot_replace_line <archivo> <vieja> <nueva> — reescribe la primera línea que coincida
# exactamente. Se hace sobre un temporal del mismo directorio y se mueve encima, para
# que un fallo a mitad no deje el archivo roto.
_glot_replace_line() {
    local file="$1"
    local old="$2"
    local new="$3"
    local tmp=""

    tmp="$(mktemp --tmpdir="$(dirname -- "$file")" .glot-line.XXXXXX)" || return 1

    if ! awk -v old="$old" -v new="$new" '
        !done && $0 == old { print new; done = 1; next }
        { print }
        END { exit(done ? 0 : 1) }' "$file" >"$tmp"; then
        rm -f -- "$tmp"
        return 1
    fi

    if ! mv -f -- "$tmp" "$file"; then
        rm -f -- "$tmp"
        return 1
    fi

    return 0
}

# _glot_close_roadmap_line <tabla> <línea> <nombre> — línea del roadmap con el lenguaje
# sumado. Conserva el formato que ya tiene la línea (identificador, marca, contador y
# lista) y solo suma: no inventa columnas ni reordena lo que no entiende. Si el nombre
# ya está en la lista devuelve la línea tal cual, que es lo que hace idempotente al
# cierre.
_glot_close_roadmap_line() {
    local table="$1"
    local line="$2"
    local name="$3"
    local id=""
    local rest=""
    local mark=""
    local x="0"
    local n=""
    local inside=""
    local joined=""
    local found=0
    local part=""
    local -a names=()

    id="${line%%[[:space:]]*}"
    rest="${line#"$id"}"
    rest="${rest#"${rest%%[![:space:]]*}"}"
    mark="${rest%% *}"

    if [[ "$rest" =~ ([0-9]+)/([0-9]+) ]]; then
        x="${BASH_REMATCH[1]}"
        n="${BASH_REMATCH[2]}"
    else
        n="$(wc -l <"$table" | tr -d ' ')"
    fi

    if [[ "$rest" == *"("*")"* ]]; then
        inside="${rest#*(}"
        inside="${inside%%)*}"
        local IFS=','
        for part in $inside; do
            part="${part#"${part%%[![:space:]]*}"}"
            [[ -n "$part" ]] && names+=("$part")
        done
        unset IFS
    fi

    for part in ${names[@]+"${names[@]}"}; do
        [[ "$part" == "$name" ]] && found=1
    done

    if ((found)); then
        printf '%s\n' "$line"
        return 0
    fi

    names+=("$name")
    x=$((x + 1))

    # bytes a propósito: el emoji no depende de que el editor lo conserve
    mark=$'\xf0\x9f\x94\x84'
    if ((x >= n)); then
        x="$n"
        mark=$'\xe2\x9c\x85'
    fi

    joined="$(printf '%s\n' "${names[@]}" |
        _glot_display_sort "$table" |
        awk 'NR > 1 { printf ", " } { printf "%s", $0 }')"

    # El espacio va **dentro** del relleno: con un id de 38 caracteres o más (`core.algorithms.data_structures_basics`
    # mide exactamente 38) `%-38s` no añade nada y la marca quedaba pegada al id, así que la línea
    # desaparecía del catálogo **en silencio** (medido el 2026-09-27).
    if [[ -n "$joined" ]]; then
        printf '%-38s%s %s/%s (%s)\n' "$id " "$mark" "$x" "$n" "$joined"
    else
        printf '%-38s%s %s/%s\n' "$id " "$mark" "$x" "$n"
    fi
}

# _glot_cmd_close [lenguaje] [fase/módulo] — cierre del módulo en un lenguaje: comprueba
# los requisitos que el script puede comprobar (el acta de evidencia en verde, el README
# del módulo y el de la fase), registra la entrada en el checklist y sube el contador y
# la lista del roadmap. **No confirma**: el commit es del autor, y la revisión cualitativa
# (pseudocódigo, divergencias idiomáticas) la sigue haciendo una persona.
# Códigos: 0 registrado (o ya estaba) · 1 entorno o dato ausente · 2 uso · 3 no se pudo
# escribir · 4 los requisitos del cierre no se cumplen.
_glot_cmd_close() {
    local target=""
    local lang=""
    local phase=""
    local module=""
    local root=""
    local sub=""
    local dir=""
    local table=""
    local display=""
    local roadmap=""
    local checklist=""
    local acta=""
    local rel_acta=""
    local verdict=""
    local commit=""
    local test_cmd=""
    local test_rc=""
    local verify_cmd=""
    local verify_rc=""
    local line=""
    local newline=""
    local stamp=""
    local entry=""
    local link=""
    local head=""

    target="$(_glot_exec_target "$@")" || return $?
    IFS=$'\t' read -r lang phase module <<<"$target"

    root="$(_glot_repo_root)" || {
        _glot_error 'no se detectó la raíz del monorepo / monorepo root not detected'
        return 1
    }

    sub="$root/$lang"
    dir="$(_glot_module_dir "$root" "$lang" "$phase" "$module")"
    roadmap="$root/docs/ROADMAP.md"
    checklist="$root/docs/ROADMAP_UPDATE_CHECKLIST.md"

    table="$(_glot_display_file)" || {
        _glot_error 'no se encontró la tabla de nombres / display table not found: data/display.tsv'
        return 1
    }
    display="$(_glot_display_name "$lang")" || {
        _glot_error "lenguaje sin nombre de presentación / language without a display name: $lang"
        return 1
    }

    line="$(_glot_roadmap_module_line "$root" "$phase" "$module")" || {
        _glot_error "el módulo no está en el roadmap / module missing from the roadmap: core.$phase.$module"
        _glot_info 'revisa / check: docs/ROADMAP.md'
        return 1
    }
    [[ -r "$checklist" ]] || {
        _glot_error "no se encontró el checklist / checklist not found: docs/ROADMAP_UPDATE_CHECKLIST.md"
        return 1
    }

    # El gitlink del monorepo tiene que ser el commit integrado del submódulo, y se comprueba
    # **antes** que nada: el paso 8 toca los índices del lenguaje, que viven dentro del
    # submódulo, así que confirmarlo después del `pointer` deja el puntero atrás y cerrar
    # registraría un commit que no es el apuntado (medido el 2026-09-28 en el laboratorio:
    # `status` decía `differs` y `close` cerraba igual, con el módulo «cerrado» apuntando a un
    # commit anterior).
    link="$(_glot_gitlink "$root" "$lang" || true)"
    head="$(git -C "$sub" rev-parse -q --verify HEAD 2>/dev/null || true)"
    if [[ -n "$link" && -n "$head" && "$link" != "$head" ]]; then
        _glot_error "el puntero del monorepo no apunta al submódulo / the monorepo pointer does not point at the submodule: $lang"
        _glot_info "el submódulo está en ${head:0:7} y el puntero en ${link:0:7} / the submodule is at ${head:0:7} and the pointer at ${link:0:7}"
        _glot_info "apunta al commit integrado / point at the integrated commit:"
        _glot_info "  glot pointer $lang $phase/$module && glot save 9 $lang $phase/$module"
        return 1
    fi

    newline="$(_glot_close_roadmap_line "$table" "$line" "$display")" || return 1

    # Idempotente: si el lenguaje ya cuenta, no hay nada que cerrar y no se le pide
    # la evidencia otra vez.
    if [[ "$newline" == "$line" ]]; then
        _glot_warn "el módulo ya cuenta con $display / the module already counts $display"
        _glot_info "línea / line: $line"
        printf '%s\n' "$line"
        return 0
    fi

    # 1. evidencia: el código y sus tests, ejecutados y en verde
    acta="$(_glot_evidence_file "$root" "$phase" "$module" "$lang")"
    rel_acta="${acta#"$root"/}"
    if [[ ! -f "$acta" ]]; then
        _glot_error "falta la evidencia del sprint / the sprint evidence is missing: $rel_acta"
        _glot_info "genérala primero / generate it first: glot evidence $lang $phase/$module"
        return 1
    fi
    verdict="$(_glot_evidence_field "$acta" verdict || true)"
    if [[ "$verdict" != "green" ]]; then
        _glot_error "la evidencia no está en verde / the evidence is not green: $rel_acta (verdict=${verdict:-?})"
        _glot_info "vuelve a generarla con la suite en verde / regenerate it with the suite green: glot evidence $lang $phase/$module"
        return 4
    fi

    # 2 y 3. documentación del módulo y de la fase (el README del lenguaje es del paso 8)
    if [[ ! -f "$dir/README.md" ]]; then
        _glot_error "falta el README del módulo / the module README is missing: ${dir#"$root"/}/README.md"
        _glot_info "lo encarga el paso 7 / step 7 requests it: glot prompt docs-module $lang $phase/$module"
        return 4
    fi
    if [[ ! -f "$sub/core/$phase/README.md" ]]; then
        _glot_error "falta el README de la fase / the phase README is missing: $lang/core/$phase/README.md"
        _glot_info "lo encarga el paso 8 / step 8 requests it: glot prompt docs-language $lang $phase/$module"
        return 4
    fi

    # la evidencia trae los comandos y sus códigos: el cierre no los reinterpreta
    commit="$(_glot_evidence_field "$acta" commit || true)"
    test_cmd="$(_glot_evidence_field "$acta" test_cmd || true)"
    test_rc="$(_glot_evidence_field "$acta" test_exit || true)"
    verify_cmd="$(_glot_evidence_field "$acta" verify_cmd || true)"
    verify_rc="$(_glot_evidence_field "$acta" verify_exit || true)"

    stamp="$(date -Iseconds)"

    # Ensayo: el diff exacto que se aplicaría, sin escribir nada.
    if ((_glot_dry_run)); then
        printf -- '-%s\n' "$line"
        printf -- '+%s\n' "$newline"
        printf '# checklist: docs/ROADMAP_UPDATE_CHECKLIST.md\n'
        printf '%s\n' "$lang"
        return 0
    fi

    if ! _glot_replace_line "$roadmap" "$line" "$newline"; then
        _glot_error 'no se pudo actualizar el roadmap / cannot update the roadmap: docs/ROADMAP.md'
        return 3
    fi

    entry="$({
        printf 'Fecha / Date: %s\n' "$stamp"
        printf 'Fase / Phase: core.%s\n' "$phase"
        printf 'Módulo(s) / Module(s): core.%s.%s\n' "$phase" "$module"
        printf 'Lenguaje(s) / Language(s): %s\n' "$lang"
        printf 'Código verificado / Code verified: yes (acta de evidencia / evidence record: `%s`, commit `%s`)\n' \
            "$rel_acta" "${commit:--}"
        printf 'Tests y comandos / Tests and commands:\n'
        printf -- '- `%s` -> código `%s`\n' "$test_cmd" "$test_rc"
        if [[ -n "$verify_cmd" ]]; then
            printf -- '- `%s` -> código `%s`\n' "$verify_cmd" "$verify_rc"
        fi
        printf 'README(s) verificado(s) / README(s) verified: yes (`%s/README.md` y `%s/core/%s/README.md`)\n' \
            "${dir#"$root"/}" "$lang" "$phase"
        printf 'Cambio en ROADMAP.md / ROADMAP.md change: `%s` -> `%s`\n' "$line" "$newline"
        printf 'Observaciones / Notes: entrada escrita por `glot close` desde la evidencia del sprint. La revisión cualitativa (pseudocódigo, divergencias idiomáticas) no la comprueba el script, y el commit lo hace el autor.\n'
    })"

    if ! printf '\n%s\n' "$entry" >>"$checklist"; then
        _glot_error 'no se pudo escribir la entrada del checklist / cannot append the checklist entry'
        return 3
    fi

    printf '%s\n' "$newline"
    _glot_info "cierre registrado / closure recorded: $lang $phase/$module"
    _glot_info "sin confirmar / not committed: el commit es tuyo / the commit is yours"

    if ! (cd -- "$root" && git diff --check >/dev/null 2>&1); then
        _glot_warn 'git diff --check informa de espacios / reports whitespace issues'
    fi

    return 0
}

# _glot_sprint_clear — cierra el sprint en el almacén: retira las claves que lo describen
# (`lang`, `phase`, `module`, `branch`, `spec`, `repo`, `target` y `cause`) para que nadie siga
# trabajando sobre una rama y un módulo ya cerrados: para continuar hay que volver a
# asignarlos con `glot use`, que además vuelve a validar. **No** toca `antigravity-model` ni
# `copilot-model` —el modelo del delegado es una preferencia de la herramienta y sus límites
# son por horas o por semana, no por sprint— ni ninguna clave que no sea del sprint, que son
# del autor.
_glot_sprint_clear() {
    local key=""

    for key in lang phase module branch spec repo target cause; do
        _glot_state_rewrite unset "$key" >/dev/null 2>&1 || true
    done

    return 0
}

# _glot_cmd_finish [lenguaje] [fase/módulo] — el cierre del monorepo en un paso (v1.6.0).
# Prepara y confirma el **puntero** (`save 9`) y registra el **cierre** (`close` + `save 10`),
# en la rama activa y **sin abrir rama propia**. Son **dos commits** a propósito, para poder
# separar el guardado del puntero del de la información; el **push lo hace el autor**. Desde
# la v1.6.2 **limpia el estado del sprint** al terminar (salvo las claves de modelo del
# delegado, `antigravity-model` y `copilot-model`, v1.7.0/v1.7.3), para que no se siga
# trabajando sobre la rama y el módulo finalizados.
# Códigos: los de `pointer` y `close` (0 correcto · 1 entorno o dato · 3 no se pudo escribir
# · 4 requisitos sin cumplir).
_glot_cmd_finish() {
    local target=""
    local lang=""
    local phase=""
    local module=""

    target="$(_glot_exec_target "$@")" || return $?
    IFS=$'\t' read -r lang phase module <<<"$target"

    _glot_cmd_pointer "$lang" "$phase/$module" || return $?
    _glot_cmd_save 9 "$lang" "$phase/$module" || return $?
    _glot_cmd_close "$lang" "$phase/$module" || return $?
    _glot_cmd_save 10 "$lang" "$phase/$module" || return $?

    _glot_info 'cierre del monorepo listo / monorepo closure ready; publica tú / you push:'
    _glot_info '  git push origin <rama-del-monorepo>'

    # El sprint ya está cerrado: se retira lo que lo describía para no seguir trabajando
    # sobre una rama y un directorio finalizados. En ensayo no se toca el estado.
    if ((_glot_dry_run)); then
        printf '# estado del sprint limpiado / sprint state cleared: lang phase module branch spec repo target cause\n'
        return 0
    fi

    _glot_sprint_clear
    _glot_info 'estado del sprint limpiado / sprint state cleared (salvo `antigravity-model` y `copilot-model` / except the model keys): para el siguiente, `glot use` / for the next one, `glot use`'
    return 0
}

# _glot_validate_file <raíz> <fase> <módulo> <lenguaje> — registro de la validación del
# sprint, en la misma carpeta de evidencia que el acta: lo que se ejecutó y lo que el
# validador informó viven juntos.
_glot_validate_file() {
    printf '%s/%s.validate.md\n' "$(_glot_evidence_dir "$1" "$2" "$3")" "$4"
}

# _glot_cmd_validate [lenguaje] [fase/módulo] — pasa el encargo `validate` (paso 6) al
# validador automático y guarda su informe como registro del sprint. La orden sale de
# `GLOT_VALIDATOR` —el encargo llega por stdin, como en `ask`— y, sin esa variable, es la
# invocación verificada de Copilot CLI en **solo lectura**: `--deny-tool write` y sin
# `--share`, porque el registro ya lo escribe `glot` y no se duplica.
# La revisión necesita leer **fuera del submódulo**: la especificación, la plantilla del README,
# `AGENT_Template.md` y el acta viven en el monorepo, así que la invocación de reserva añade
# `--add-dir` con la raíz (v1.6.3). Medido el 2026-10-01: sin él, el validador de `crystal
# algorithms/data_structures_basics` no pudo comprobar la especificación ni el acta y lo dejó
# como dos notas en vez de revisarlos. Un `GLOT_VALIDATOR` propio puede citar las rutas con
# `{root}`, `{module_dir}`, `{model}` y `{effort}`, los mismos marcadores que el delegado.
# El **modelo, el esfuerzo y el tope de créditos salen del perfil** de la plantilla
# (`model:` + `data/models.tsv`, L6.5); el modelo viaja además por entorno para que un
# validador propio pueda leerlo.
# El validador es **opcional**: sin él, el verbo avisa y devuelve `1`.
# Códigos: 0 sin hallazgos · 1 sin validador o entorno · 2 uso · 3 no se pudo ejecutar o
# no se pudo leer el veredicto · 4 con hallazgos.
_glot_cmd_validate() (
    local target=""
    local lang=""
    local phase=""
    local module=""
    local root=""
    local sub=""
    local dir=""
    local request=""
    local record=""
    local rel_record=""
    local template=""
    local profile=""
    local pname=""
    local pmodel=""
    local effort=""
    local credits=""
    local tier=""
    local requests=""
    local pagy_model=""
    local cop_state=""
    local cmd=""
    local response=""
    local rc=0
    local status=0
    local verdict=""
    local findings=""
    local stamp=""
    local branch=""
    local commit=""
    local dirty="no"

    local route=cop model_override="" effort_override="" arg=""
    local -a args=()
    while (($#)); do
        case "$1" in
            --delegate|--model|--effort)
                if (($# < 2)); then _glot_error "falta valor / missing value: $1"; return 2; fi
                arg="$1"
                case "$arg" in
                    --delegate) route="$(_glot_delegate_effective "$2")" || return 2 ;;
                    --model) model_override="$2" ;;
                    --effort) effort_override="$2" ;;
                esac
                shift 2 ;;
            --delegate=*) route="$(_glot_delegate_effective "${1#*=}")" || return 2; shift ;;
            --model=*) model_override="${1#*=}"; shift ;;
            --effort=*) effort_override="${1#*=}"; shift ;;
            *) args+=("$1"); shift ;;
        esac
    done
    if [[ "$route" == agy ]]; then
        _glot_error 'validate exige Copilot nativo u OpenRouter para garantizar solo lectura / validate requires Copilot or OpenRouter for read-only enforcement'
        return 2
    fi
    target="$(_glot_exec_target "${args[@]}")" || return $?
    IFS=$'\t' read -r lang phase module <<<"$target"

    root="$(_glot_repo_root)" || {
        _glot_error 'no se detectó la raíz del monorepo / monorepo root not detected'
        return 1
    }

    sub="$root/$lang"
    dir="$(_glot_module_dir "$root" "$lang" "$phase" "$module")"
    if [[ ! -d "$dir" ]]; then
        _glot_error "el módulo no existe / module not found: $dir"
        _glot_info "sitúalo primero / place it first: glot use $lang $phase/$module"
        return 1
    fi

    # El encargo es el mismo que imprime `glot prompt validate`: una sola verdad.
    request="$(_glot_prompt_build validate "$lang" "$phase/$module")" || return $?

    # El perfil sale del `model:` de la plantilla y del catálogo: aquí no hay literales de
    # modelo, esfuerzo ni créditos que se puedan quedar viejos por su cuenta.
    _glot_model_resolve "$route" validate "$model_override" "$effort_override" || return $?
    pmodel="$GLOT_DELEGATE_MODEL"
    effort="$GLOT_DELEGATE_EFFORT"
    credits="$GLOT_DELEGATE_CREDITS"
    tier="-"

    # El validador lee fuera del submódulo, así que necesita la raíz y el módulo por variable:
    # los marca `_glot_delegate_env` (el mismo entorno que el delegado de `ask`) y el modelo y
    # el esfuerzo del perfil viajan con ellos. Sin capturar la salida: dentro de un `$( )` el
    # `export` se perdería.
    _glot_delegate_env "$lang" "$phase/$module"
    GLOT_DELEGATE_MODEL="$pmodel"
    export GLOT_DELEGATE_MODEL
    GLOT_DELEGATE_EFFORT="$effort"
    export GLOT_DELEGATE_EFFORT

    if [[ -n "${GLOT_VALIDATOR:-}" ]]; then
        cmd="$(_glot_delegate_expand "$GLOT_VALIDATOR")" || return $?
    else
        if ! command -v copilot >/dev/null 2>&1; then
            _glot_error 'no hay validador / no validator configured'
            _glot_info 'define GLOT_VALIDATOR o instala Copilot CLI / set GLOT_VALIDATOR or install Copilot CLI'
            _glot_info 'el validador es opcional; mira / the validator is optional; see: glot help validate'
            return 1
        fi
        cmd="copilot -C \"$dir\" -p \"\$(cat)\" -s --output-format json --model $pmodel $GLOT_DELEGATE_REASONING_ARGS"
        if [[ "$credits" != "-" ]]; then cmd+=" --max-ai-credits $credits"; fi
        if [[ "$tier" != "-" ]]; then
            cmd+=" --auto-tier $tier"
        fi
        cmd+=" --add-dir \"$root\" --allow-all-tools --deny-tool write"
    fi

    record="$(_glot_validate_file "$root" "$phase" "$module" "$lang")"
    rel_record="${record#"$root"/}"

    if ((_glot_dry_run)); then
        printf '%s\n' "${cmd//\$(cat)/<encargo>}"
        printf '# registro / record: %s\n' "$rel_record"
        printf '%s\n' "$record"
        return 0
    fi

    if [[ "$effort" == "-" && "$cmd" == *--reasoning-effort* ]]; then
        _glot_error 'orden de validador con effort incompatible / incompatible validator effort command'
        return 2
    fi
    _glot_info "validate: route=$route model=$pmodel effort=$effort"
    response="$(printf '%s\n' "$request" | eval "$cmd")" || rc=$?

    if ((rc != 0)); then
        _glot_error "el validador falló / the validator failed: código / code $rc"
        return 3
    fi

    # El veredicto se lee, no se adivina: la plantilla exige una última línea con la forma
    # `glot:validate verdict=… findings=…`. Un valor que no sea uno de los dos esperados es
    # un error, no una interpretación.
    verdict="$(printf '%s\n' "$response" | grep -o 'glot:validate verdict=[a-zA-Z]*' | tail -1 | sed 's/.*=//' || true)"
    findings="$(printf '%s\n' "$response" | grep -o 'glot:validate verdict=[a-zA-Z]* findings=[0-9]*' | tail -1 | sed 's/.*findings=//' || true)"

    case "$verdict" in
        clean | findings) ;;
        "")
            _glot_error 'no se pudo leer el veredicto del validador / cannot read the validator verdict'
            _glot_info 'la plantilla exige una última línea / the template requires a final line: glot:validate verdict=clean findings=0'
            return 3
            ;;
        *)
            _glot_error "veredicto inesperado / unexpected verdict: $verdict"
            _glot_info 'solo valen clean y findings / only clean and findings are valid'
            return 3
            ;;
    esac

    if [[ "$verdict" == "clean" ]]; then
        status=0
        _glot_info 'validación sin hallazgos / validation with no findings'
    else
        status=4
        _glot_warn "la validación tiene hallazgos / validation has findings: ${findings:-?}"
    fi

    branch="$(git -C "$sub" symbolic-ref --short -q HEAD || true)"
    commit="$(git -C "$sub" rev-parse --short HEAD 2>/dev/null || true)"
    if [[ -n "$(git -C "$sub" status --porcelain 2>/dev/null || true)" ]]; then
        dirty="yes"
    fi
    stamp="$(date -Iseconds)"

    if ! mkdir -p -- "$(_glot_evidence_dir "$root" "$phase" "$module")"; then
        _glot_error 'no se pudo crear la carpeta de evidencia / cannot create the evidence directory'
        return 3
    fi

    if ! {
        printf '# Validación — %s %s/%s\n\n' "$lang" "$phase" "$module"
        printf '<!-- glot:validate\n'
        printf 'lang=%s\n' "$lang"
        printf 'phase=%s\n' "$phase"
        printf 'module=%s\n' "$module"
        printf 'branch=%s\n' "${branch:-detached}"
        printf 'commit=%s\n' "${commit:--}"
        printf 'dirty=%s\n' "$dirty"
        printf 'date=%s\n' "$stamp"
        printf 'validator=%s:%s\n' "$route" "$pmodel"
        printf 'verdict=%s\n' "$verdict"
        printf 'findings=%s\n' "${findings:-0}"
        printf '%s\n\n' '-->'
        printf '## Informe del validador / Validator report\n\n'
        printf '````text\n%s\n````\n' "${response:-(sin salida / no output)}"
    } >"$record"; then
        _glot_error "no se pudo escribir el registro / cannot write the record: $rel_record"
        return 3
    fi

    printf '%s\n' "$response"
    _glot_info "registro escrito / record written: $rel_record"
    return "$status"
)

_glot_usage() {
    cat <<'EOF'
glot — CLI del monorepo / monorepo CLI

Uso / Usage:
  glot <verbo> [argumentos]

Verbos / Verbs:
  version            Versión instalada / installed version
  help [verbo]       Esta ayuda o la de un verbo / this help or a verb's
  doctor             Diagnóstico del entorno y del repositorio / environment check
  greet [nombre]     Saludo; el nombre llega por argumento o stdin
                     Greeting; the name comes as an argument or from stdin
  set <clave> <valor> Guarda una clave del estado / stores a state key
  get <clave>        Imprime el valor de la clave / prints the key value
  unset <clave>      Elimina la clave / removes the key
  list                Lista el estado como clave=valor / lists state as key=value
  path                Imprime la ruta del archivo de estado / prints the state file path
  langs               Catálogo de lenguajes: lenguaje<TAB>prueba nativa
                     Language catalogue: language<TAB>native test command
  modules [fase]      Catálogo de módulos del roadmap: id<TAB>fase<TAB>módulo<TAB>especificación
                     Roadmap module catalogue: id<TAB>phase<TAB>module<TAB>specification
  models              Catálogo de perfiles y modelos: perfil<TAB>modelo<TAB>esfuerzo<TAB>créditos<TAB>auto<TAB>encargos<TAB>modelo AGY
                     Profile and model catalogue: profile<TAB>model<TAB>effort<TAB>credits<TAB>auto<TAB>requests<TAB>AGY model
  delegates [delegado]
                     Catálogo de alias de modelo por delegado: delegado<TAB>alias<TAB>modelo, de más barato a más caro
                     Per-delegate model alias catalogue: delegate<TAB>alias<TAB>model, cheapest to most expensive
  progress [fase]     Estado del roadmap: contadores globales, o una línea por módulo
                     de la fase / roadmap state: global counters, or one line per module
  completion [shell]  Imprime el autocompletado en stdout (bash|zsh)
                     Prints the completion script to stdout (bash|zsh)
  test [lenguaje] [fase/módulo]
                     Ejecuta la suite del módulo asignado en su directorio; la salida
                     del runner va a stdout. Sin argumentos usa el estado del sprint
                     Runs the assigned module's suite in its directory; the runner's
                     output goes to stdout. With no arguments it uses the sprint state
  sync-build <library|test> <Haskell.Module> [lenguaje] [fase/módulo]
                     Declara un módulo interno Haskell en el target reconocido.
                     `-n` muestra el cambio; configuraciones propias se conservan
                     Declares a Haskell internal module in a recognized target.
                     `-n` previews the change; custom configurations are preserved
  verify [lenguaje] [fase/módulo]
                     Ejecuta el verificador: lint idiomático (sintaxis y formato), con la
                     herramienta del lenguaje; `skipped` si aún no tiene uno. **No**
                     comprueba que la suite pase (eso es `test`), **no** busca valores
                     codificados para aprobar los casos (eso es `validate`) y el análisis
                     estático de seguridad queda **fuera de alcance**
                     Runs the verifier: idiomatic lint (syntax and formatting), with the
                     language tool; `skipped` when there is none yet. It does **not** check
                     the whole suite (that is `test`), does **not** look for values
                     hardcoded to pass the cases (that is `validate`) and static security
                     analysis is **out of scope**
  evidence [lenguaje] [fase/módulo]
                     Ejecuta la suite y el verificador y deja el acta con la salida real
                     en `docs/evidence/`; con algo en rojo escribe el acta igual y
                     devuelve 4
                     Runs the suite and the verifier and writes the record with the real
                     output under `docs/evidence/`; when something is red it writes the
                     record anyway and returns 4
  close [lenguaje] [fase/módulo]
                     Cierra el módulo: comprueba la evidencia en verde y los README,
                     registra la entrada del checklist y sube el contador y la lista
                     del roadmap. No confirma: el commit es del autor
                     Closes the module: checks the green evidence and the READMEs,
                     records the checklist entry and raises the roadmap counter and
                     list. It does not commit: the commit is the author's
  validate [lenguaje] [fase/módulo]
                     Pasa el encargo `validate` al validador automático y guarda su
                     informe como registro del sprint; devuelve 4 si hay hallazgos y 1
                     si no hay validador. El validador es opcional
                     Hands the `validate` request to the automatic validator and keeps
                     its report as the sprint record; returns 4 with findings and 1 with
                     no validator. The validator is optional
  prompt [encargo] [lenguaje] [fase/módulo]
                     Sin encargo, lista el registro; con encargo, imprime el encargo
                     armado con el estado del sprint. No muta nada
                     With no request it lists the registry; with one it prints the
                     request built from the sprint state. It mutates nothing
  ask <encargo> [lenguaje] [fase/módulo] [--delegate copilot|antigravity|open-router] [--model <id>] [--effort <nivel>]
                     Arma el encargo y lo envía al delegado por stdin: --delegate elige
                     entre GLOT_DELEGATE_COP (Copilot) y GLOT_DELEGATE_AGY (Antigravity), y
                     sin él, con uno solo configurado, se
                     usa ese. El modelo sale del **rol** (perfil del encargo; para AGY,
                     la clave `antigravity-model` con un alias
                     de `data/delegates.tsv`) y `--model`/`GLOT_MODEL` y
                     `--effort`/`GLOT_EFFORT` lo cambian para una corrida
                     Builds the request and pipes it to the delegate over stdin: --delegate
                     chooses between GLOT_DELEGATE_COP (Copilot) and GLOT_DELEGATE_AGY
                     (Antigravity), and without it, with
                     only one set, that one is used. The model comes from the **role** (the
                     request profile; for AGY, the `antigravity-model`
                     key with an alias from `data/delegates.tsv`) and
                     `--model`/`GLOT_MODEL` and `--effort`/`GLOT_EFFORT` change it for one run
                     OpenRouter es una ruta explícita; overrides autorizados por encargo.
                     OpenRouter is explicit; every override is request-authorized.
                     validate admite las mismas opciones en copilot y open-router.
                     validate accepts the same options on copilot and open-router.
  use <lenguaje> <fase>/<módulo> [tipo]
                     Sitúa el trabajo: valida y, con el árbol limpio, activa o crea
                     la rama {tipo}/{fase}/{módulo} desde main y la publica con
                     upstream; con trabajo sin confirmar solo informa (si ya estás
                     en la rama, la republica). Guarda el estado e imprime la ruta
                     Locates the work: validates and, with a clean tree, activates or
                     creates the {tipo}/{fase}/{módulo} branch from main and publishes
                     it with upstream; with uncommitted work it only reports (if you
                     are already on the branch, it republishes it). Stores state and
                     prints the module path
  new [lenguaje] [fase/módulo]
                     Inicializa el lenguaje y crea el esqueleto mecánico del módulo:
                     ejecuta el inicializador del catálogo (o crea las carpetas si el
                     esqueleto es manual) y normaliza lo que deja. No escribe la suite
                     Initialises the language and creates the module's mechanical
                     skeleton: runs the catalogue initializer (or creates the folders
                     when the skeleton is manual) and normalises what it leaves. It
                     does not write the suite
  scaffold [lenguaje] [fase/módulo]
                     Completa lo que `new` deja a medias: framework de pruebas,
                     referencias entre proyectos, limpieza de la plantilla, renombres a la
                     convención del lenguaje y ficheros vacíos. Las filas manual del dato
                     no se ejecutan: se anuncian al autor
                     Completes what `new` leaves half done: test framework, cross-project
                     references, template cleanup, renames to the language convention and
                     empty files. The catalogue's manual rows are not executed: they are
                     announced to the author
  save <paso|alias> [lenguaje] [fase/módulo] [--cause "<texto>"]
                     Confirma con el mensaje de la convención del repositorio, que sale
                     del catálogo de commits. Los pasos del monorepo (9 y 10) añaden
                     solo sus rutas. --cause añade el cuerpo del commit y es obligatoria
                     en el retrabajo (4e correct, 5b fix, 5c refactor), que también la
                     toma de la clave de estado `cause`; --causa se acepta como alias.
                     Sin push. Con la capa cargable, confirmar el paso 7 u 8 deja al autor
                     en la raíz del lenguaje, que es donde se integra el submódulo
                     Commits with the message from the repository convention, taken
                     from the commit catalogue. Monorepo steps (9 and 10) add only
                     their own paths. --cause adds the commit body and is required in
                     rework (4e correct, 5b fix, 5c refactor), which also takes it from
                     the `cause` state key; --causa is accepted as an alias. No push.
                     With the loadable layer, committing steps 7 or 8 leaves the author
                     at the language root, which is where the submodule is integrated
  status [lenguaje]
                     Submódulos, ramas y punteros, solo lectura: una línea por lenguaje
                     con lang<TAB>branch<TAB>pointer<TAB>worktree. El puntero es `ok`,
                     `differs`, `uninitialised` o `unknown`
                     Submodules, branches and pointers, read-only: one line per language
                     with lang<TAB>branch<TAB>pointer<TAB>worktree. The pointer is `ok`,
                     `differs`, `uninitialised` or `unknown`
  artifacts [lenguaje]
                     Lista archivos versionados que coinciden con reglas ignore, sin cambiarlos.
                     Lists tracked files matching ignore rules without changing them.
  integrate [lenguaje] [fase/módulo]
                     Integra localmente la rama guardada en main con --no-ff; sin push ni cd.
                     Locally merges the saved branch into main with --no-ff; no push or cd.
  finish [lenguaje] [fase/módulo]
                     Cierre del monorepo en un paso: prepara y confirma el puntero
                     (`save 9`) y registra el cierre (`close` + `save 10`), en la rama
                     activa y sin abrir rama. Dos commits; el push es tuyo
                     Monorepo closure in one step: prepares and commits the pointer
                     (`save 9`) and records the closure (`close` + `save 10`), on the
                     active branch and opening no branch. Two commits; the push is yours
  pointer [lenguaje] [fase/módulo]
                     Prepara el puntero del submódulo: exige que su HEAD sea el de
                     origin/main y añade el gitlink en la rama activa, sin abrir ni
                     publicar rama propia. No confirma: lo hace `glot save 9`
                     Prepares the submodule pointer: requires its HEAD to be the origin/main
                     one and stages the gitlink on the active branch, opening and
                     publishing no branch of its own. It does not commit: `glot save 9` does
  clean [lenguaje] [fase/módulo]
                     Borra lo que el .gitignore del lenguaje declara como artefacto,
                     solo en el directorio del módulo, y sincroniza el submódulo
                     Removes what the language .gitignore declares as an artefact, only
                     inside the module directory, and syncs the submodule
  install            Deja la copia estable (~/.local/share/glot), el enlace del PATH, el
                     completado y el bloque del rc. Idempotente
                     Leaves the stable copy, the PATH symlink, the completion and the rc
                     block. Idempotent
  uninstall          Deshace lo que dejó install. Idempotente
                     Undoes what install left behind. Idempotent

Opciones globales / Global options:
  -q, --quiet        Silencia el diagnóstico de stderr / silence stderr diagnostics
  -n, --dry-run      No escribe ni toca git: muestra el plan / writes nothing and touches no git: shows the plan
  -h, --help         Igual que help / same as help
  --version          Igual que version / same as version
EOF
}

_glot_help_verb() {
    case "$1" in
        version | -V | --version)
            printf 'glot version — escribe la versión instalada / prints the installed version\n'
            ;;
        help | -h | --help)
            printf 'glot help [verbo] — ayuda general o de un verbo / general or per-verb help\n'
            ;;
        doctor)
            printf 'glot doctor — diagnóstico: versión de bash, git, raíz del monorepo y ruta del estado\n'
            printf 'glot doctor — diagnostics: bash version, git, monorepo root and state path\n'
            printf 'Comprueba además la instalación y las shells (install:, shell:, shell_loaded:),\n'
            printf 'el estado resuelto (state_root:) y las toolchains declaradas (toolchains:)\n'
            printf 'It also checks the installation and the shells (install:, shell:, shell_loaded:),\n'
            printf 'the resolved state (state_root:) and the declared toolchains (toolchains:)\n'
            printf 'De la copia instalada informa las **dos orillas** de la deriva: install_copy:\n'
            printf '(retoque a mano) e install_source_state: (el clon avanzó, o ya no está),\n'
            printf 'con glot install como remedio\n'
            printf 'Of the installed copy it reports the **two banks** of the drift: install_copy:\n'
            printf '(a manual tweak) and install_source_state: (the clone moved on, or is gone),\n'
            printf 'with glot install as the remedy\n'
            printf 'De las toolchains informa la cobertura y la presencia de las declaradas, y\n'
            printf 'comprueba la serie del lenguaje del sprint: una versión distinta se informa\n'
            printf 'como differs y no cambia el código, pero una herramienta que falte sí\n'
            printf 'Of the toolchains it reports the coverage and the presence of the declared ones,\n'
            printf 'and checks the sprint language series: a differing version is reported as\n'
            printf 'differs and does not change the code, but a missing tool does\n'
            ;;
        greet)
            printf 'glot greet [nombre] — saluda con el nombre dado o leído de stdin\n'
            printf 'glot greet [name] — greets with the given name or one read from stdin\n'
            ;;
        set)
            printf 'glot set <clave> <valor> — guarda una clave en el estado (claves [A-Za-z0-9_.-])\n'
            printf 'glot set <key> <value> — stores a state key (keys [A-Za-z0-9_.-])\n'
            printf 'Claves reservadas / reserved keys: lang, phase, module, branch, spec, repo, target, cause, antigravity-model, copilot-model, open-router-model\n'
            printf '`glot finish` las limpia al cerrar el sprint, salvo las de modelo / `glot finish` clears them when the sprint closes, except the model keys\n'
            printf 'Las de modelo toman un alias de `data/delegates.tsv` (o un id de esa tabla):\n'
            printf 'The model keys take an alias from `data/delegates.tsv` (or an id in that table):\n'
            printf 'Alias por ruta / route aliases: glot delegates antigravity|copilot|open-router\n'
            printf 'Los ids de `copilot-model` son de OpenRouter y apuntan su proveedor propio\n'
            printf 'The `copilot-model` ids come from OpenRouter and point its custom provider\n'
            ;;
        get)
            printf 'glot get <clave> — imprime el valor; 1 si la clave no existe\n'
            printf 'glot get <key> — prints the value; 1 when the key does not exist\n'
            ;;
        unset)
            printf 'glot unset <clave> — elimina la clave; es idempotente\n'
            printf 'glot unset <key> — removes the key; it is idempotent\n'
            ;;
        list)
            printf 'glot list — lista el estado como clave=valor ordenado por clave\n'
            printf 'glot list — lists the state as key=value sorted by key\n'
            ;;
        path)
            printf 'glot path — imprime la ruta del archivo de estado\n'
            printf 'glot path — prints the state file path\n'
            ;;
        langs)
            printf 'glot langs — catálogo de lenguajes: lenguaje<TAB>comando nativo de pruebas\n'
            printf 'glot langs — language catalogue: language<TAB>native test command\n'
            printf 'Lenguajes de .gitmodules; el comando nativo sale de data/languages.tsv\n'
            printf 'Languages from .gitmodules; the native command comes from data/languages.tsv\n'
            ;;
        modules)
            printf 'glot modules [fase] — catálogo de módulos del roadmap\n'
            printf 'glot modules [phase] — roadmap module catalogue\n'
            printf 'Columnas / columns: id<TAB>fase<TAB>módulo<TAB>especificación (- si falta)\n'
            ;;
        models)
            printf 'glot models — catálogo de perfiles y modelos (data/models.tsv)\n'
            printf 'glot models — profile and model catalogue (data/models.tsv)\n'
            printf 'Columnas / columns: perfil<TAB>modelo Copilot<TAB>esfuerzo<TAB>créditos<TAB>auto<TAB>encargos<TAB>modelo AGY\n'
            printf 'El campo 7 es el modelo de AGY del perfil / field 7 is the profile AGY model\n'
            printf 'El adaptador puede fijar esfuerzo por ruta; --effort y GLOT_EFFORT tienen prioridad\n'
            printf 'An adapter can set route-specific effort; --effort and GLOT_EFFORT take precedence\n'
            printf 'Los alias de `glot set antigravity-model` y `copilot-model` son de `glot delegates`\n'
            printf 'The `glot set antigravity-model` and `copilot-model` aliases come from `glot delegates`\n'
            ;;
        delegates)
            printf 'glot delegates [delegado] — catálogo de alias de modelo por delegado (data/delegates.tsv)\n'
            printf 'glot delegates [delegate] — per-delegate model alias catalogue (data/delegates.tsv)\n'
            printf 'Columnas / columns: delegado<TAB>alias<TAB>modelo\n'
            printf 'Rutas independientes / independent routes: antigravity (agy), copilot, open-router\n'
            printf 'OpenRouter usa Copilot BYOK; copilot es nativo / OpenRouter uses Copilot BYOK; copilot is native\n'
            printf 'Sin fallback automático; overrides limitados por encargo / no automatic fallback; request-restricted overrides\n'
            ;;
        progress)
            printf 'glot progress [fase] — estado del roadmap, que es la fuente de verdad\n'
            printf 'glot progress [phase] — roadmap state, which is the source of truth\n'
            printf 'Sin fase / without a phase: registrados, homologados, modulos, pares_hechos, pares_total\n'
            printf 'Con fase / with a phase: modulo<TAB>estado<TAB>hechos<TAB>total\n'
            ;;
        completion)
            printf 'glot completion [bash|zsh] — imprime el autocompletado en stdout\n'
            printf 'glot completion [bash|zsh] — prints the completion script to stdout\n'
            printf 'No lo instala: eso es de install, que es quien toca el shell del usuario\n'
            printf 'It does not install it: that is install, which is what touches the user shell\n'
            ;;
        test)
            printf 'glot test [lenguaje] [fase/módulo] — ejecuta la suite del módulo asignado\n'
            printf 'glot test [language] [phase/module] — runs the assigned module suite\n'
            printf 'En el directorio del módulo, con el comando nativo del lenguaje; la salida del runner va a stdout\n'
            printf 'In the module directory, with the language native command; the runner output goes to stdout\n'
            printf 'Códigos / codes: 0 verde · 1 no se pudo preparar · 4 falló / failed\n'
            ;;
        sync-build)
            printf 'glot sync-build <library|test> <Haskell.Module> [lenguaje] [fase/módulo]\n'
            printf 'Declara un módulo interno existente en el target Cabal reconocido; -n muestra el cambio.\n'
            printf 'Declares an existing internal module in the recognized Cabal target; -n previews changes.\n'
            printf 'Solo Haskell; no conecta runners ni modifica configuraciones Cabal desconocidas.\n'
            printf 'Haskell only; it neither connects runners nor edits unrecognized Cabal configurations.\n'
            printf 'Códigos / codes: 0 correcto · 1 no reconocido o inseguro · 2 uso\n'
            ;;
        verify)
            printf 'glot verify [lenguaje] [fase/módulo] — ejecuta el verificador del lenguaje\n'
            printf 'glot verify [language] [phase/module] — runs the language verifier\n'
            printf 'Sintaxis o formato, con la herramienta del propio lenguaje; `skipped` si no hay\n'
            printf 'Syntax or formatting, with the language own tool; `skipped` when there is none\n'
            printf 'Alcance / scope: es un lint, no un analizador. No comprueba que la suite pase\n'
            printf '(eso es `test`), no busca valores codificados para aprobar los casos (eso es\n'
            printf '`validate`) y el analisis estatico de seguridad queda fuera de alcance\n'
            printf 'It is a lint, not an analyser: it does not check the suite (`test`), it does not\n'
            printf 'look for hardcoded values (`validate`) and static security analysis is out of scope\n'
            printf 'Códigos / codes: 0 correcto · 4 hallazgos / findings\n'
            ;;
        evidence)
            printf 'glot evidence [lenguaje] [fase/módulo] — deja el acta del sprint\n'
            printf 'glot evidence [language] [phase/module] — writes the sprint record\n'
            printf 'Ejecuta la suite y el verificador del módulo y guarda en docs/evidence/\n'
            printf 'lo que pasó de verdad: fecha, rama, commit del submódulo, los comandos,\n'
            printf 'su salida tal cual y su código de salida. El acta se escribe aunque la\n'
            printf 'suite esté en rojo, y entonces el verbo devuelve 4\n'
            printf 'Runs the module suite and verifier and keeps under docs/evidence/ what\n'
            printf 'actually happened: date, branch, submodule commit, the commands, their\n'
            printf 'output as is and their exit code. The record is written even when the\n'
            printf 'suite is red, and then the verb returns 4\n'
            printf 'El acta es del monorepo y apunta al commit del submódulo: el commit lo\n'
            printf 'haces tú / the record belongs to the monorepo and points at the submodule\n'
            printf 'commit: committing it is your call\n'
            printf 'Códigos / codes: 0 verde · 1 entorno · 2 uso · 3 no se pudo escribir · 4 en rojo\n'
            ;;
        close)
            printf 'glot close [lenguaje] [fase/módulo] — cierra el módulo en ese lenguaje\n'
            printf 'glot close [language] [phase/module] — closes the module for that language\n'
            printf 'Comprueba lo que el script puede comprobar: el acta de `glot evidence` en\n'
            printf 'verde, el README del módulo y el de la fase. Después registra la entrada\n'
            printf 'en el checklist y sube el contador y la lista del roadmap, con el nombre\n'
            printf 'de presentación del lenguaje\n'
            printf 'Checks what the script can check: the `glot evidence` record in green, the\n'
            printf 'module README and the phase README. Then it records the checklist entry\n'
            printf 'and raises the roadmap counter and list, with the language display name\n'
            printf 'Lo que no comprueba: la revisión cualitativa (pseudocódigo, divergencias\n'
            printf 'idiomáticas). Y lo que no hace: confirmar, eso es tuyo\n'
            printf 'What it does not check: the qualitative review (pseudocode, idiomatic\n'
            printf 'divergences). And what it does not do: commit, that is yours\n'
            printf 'Es idempotente: si el lenguaje ya está en la lista, no suma dos veces\n'
            printf 'It is idempotent: if the language is already listed, it does not count twice\n'
            printf 'Códigos / codes: 0 registrado o ya estaba · 1 falta un dato · 2 uso · 3 no se pudo escribir · 4 requisitos sin cumplir\n'
            ;;
        validate)
            printf 'glot validate [lenguaje] [fase/módulo] — valida el módulo con el validador\n'
            printf 'glot validate [language] [phase/module] — validates the module with the validator\n'
            printf 'Pasa el encargo `validate` (el mismo que imprime `glot prompt validate`) al\n'
            printf 'validador y guarda su informe en `docs/evidence/{fase}/{modulo}/{lenguaje}.validate.md`\n'
            printf 'Hands the `validate` request (the one `glot prompt validate` prints) to the\n'
            printf 'validator and keeps its report in `docs/evidence/{phase}/{module}/{language}.validate.md`\n'
            printf 'La orden sale de GLOT_VALIDATOR y el encargo llega por stdin, como en `ask`\n'
            printf 'The command comes from GLOT_VALIDATOR and the request arrives over stdin, as in `ask`\n'
            printf 'En la orden, {root}, {module_dir}, {model} y {effort} los resuelve glot\n'
            printf 'In the command, {root}, {module_dir}, {model} and {effort} are resolved by glot\n'
            printf 'La revisión lee fuera del submódulo (especificación, plantilla, acta): la orden\n'
            printf 'de reserva añade `--add-dir` con la raíz del monorepo / the check reads outside the\n'
            printf 'submodule (spec, template, record): the fallback command adds `--add-dir` with the root\n'
            printf 'El modelo, el esfuerzo y el tope de créditos salen del perfil del encargo\n'
            printf '(`model:` en la plantilla y glot/data/models.tsv); el modelo va además en COPILOT_MODEL\n'
            printf 'The model, the effort and the credit cap come from the request profile\n'
            printf '(`model:` in the template and glot/data/models.tsv); the model also travels in COPILOT_MODEL\n'
            printf 'Sin GLOT_VALIDATOR se usa la invocación verificada de Copilot CLI en solo\n'
            printf 'lectura. El validador es opcional: sin él se avisa y se devuelve 1\n'
            printf 'Without GLOT_VALIDATOR the verified Copilot CLI invocation is used, read-only.\n'
            printf 'The validator is optional: with none it warns and returns 1\n'
            printf 'El veredicto se lee de la última línea del informe, que la plantilla exige:\n'
            printf '`glot:validate verdict=clean|findings findings=N`. Sin ella no se adivina nada\n'
            printf 'The verdict is read from the report last line, which the template requires:\n'
            printf '`glot:validate verdict=clean|findings findings=N`. Without it nothing is guessed\n'
            printf 'Códigos / codes: 0 sin hallazgos · 1 sin validador · 2 uso · 3 no se pudo ejecutar · 4 con hallazgos\n'
            ;;
        prompt)
            printf 'glot prompt [encargo] [lenguaje] [fase/módulo]\n'
            printf 'Sin encargo lista el registro de plantillas de glot/prompts\n'
            printf 'With no request it lists the template registry in glot/prompts\n'
            printf 'El registro lleva nombre, paso, modelo y descripción\n'
            printf 'The registry carries name, step, model and description\n'
            printf 'Con encargo imprime el encargo armado: estado del sprint + plantilla expandida\n'
            printf 'With a request it prints the built request: sprint state + expanded template\n'
            printf 'Incluye la política compartida: data_structures_basics, después numbers,\n'
            printf 'con agrupación por tema y lenguaje; política ausente o vacía devuelve 1\n'
            printf 'Includes shared policy: data_structures_basics, then numbers, with topic-\n'
            printf 'and language-aware grouping; missing or empty policy returns 1\n'
            printf 'Marcadores / placeholders: lang, phase, module, Module, repo, branch, spec, module_dir\n'
            printf 'La cabecera lleva además `root`, la raíz del monorepo, y las fuentes que la\n'
            printf 'plantilla declara (`sources:`) se listan para lectura y se avisan por stderr si no están\n'
            printf 'The header also carries `root`, the monorepo root, and the sources the template\n'
            printf 'declares (`sources:`) are listed for reading and warned about on stderr when missing\n'
            printf 'Las rutas del encargo van **absolutas** (`root`, `spec`, `module_dir` y las citas de\n'
            printf 'la plantilla que son relativas a la raíz del monorepo): el delegado resuelve las\n'
            printf 'relativas contra su repositorio —el submódulo— y buscaba rutas que no existen\n'
            printf 'Every path in the request is **absolute** (`root`, `spec`, `module_dir` and the template\n'
            printf 'citations relative to the monorepo root): the delegate resolves relative ones against\n'
            printf 'its own repository —the submodule— and looked for paths that do not exist\n'
            printf 'No muta nada y no necesita -n / it mutates nothing and does not need -n\n'
            ;;
        ask)
            printf 'glot ask <encargo> [lenguaje] [fase/módulo] [--delegate copilot|antigravity|open-router] [--model <alias|id>] [--effort <nivel>]\n'
            printf '  — envía el encargo al delegado / pipes the request to the delegate\n'
            printf 'Las órdenes viven en el entorno del autor, no en el repositorio: GLOT_DELEGATE_COP\n'
            printf '(Copilot) y GLOT_DELEGATE_AGY (Antigravity);\n'
            printf 'GLOT_DELEGATE es el alias del primero\n'
            printf 'The commands live in the author environment, not in the repository: GLOT_DELEGATE_COP\n'
            printf '(Copilot) and GLOT_DELEGATE_AGY (Antigravity);\n'
            printf 'GLOT_DELEGATE is the old alias of the first one\n'
            _glot_delegates_hint
            printf 'Cada una es la invocación verificada de su CLI; se pegan en el rc y las imprime\n'
            printf 'también `glot install`, además de este verbo cuando le falta el delegado\n'
            printf 'Each one is the verified invocation of its CLI; they go in the rc and are printed\n'
            printf 'by `glot install` too, and by this verb when the delegate is missing\n'
            printf 'En la orden, {root}, {spec} y {module_dir} los resuelve glot; el encargo va por stdin\n'
            printf 'In the command, {root}, {spec} and {module_dir} are resolved by glot; the request goes over stdin\n'
            printf 'Sin delegado, o con dos configurados sin --delegate, devuelve 1 y 2\n'
            printf 'With no delegate, or two set without --delegate, it returns 1 and 2\n'
            printf 'El modelo sale del perfil o de la clave del delegado (`antigravity-model`,\n'
            printf '`copilot-model`, `open-router-model`), viaja como COPILOT_MODEL (y COPILOT_AUTO_TIER si el perfil lo\n'
            printf 'declara) junto con GLOT_ROOT, GLOT_MODULE_DIR, GLOT_DELEGATE_MODEL y\n'
            printf 'GLOT_DELEGATE_EFFORT: entorno, no flags. `--model`/`GLOT_MODEL` y `--effort`/`GLOT_EFFORT`\n'
            printf 'lo cambian para una corrida; `glot set antigravity-model|copilot-model <alias>` lo\n'
            printf 'fija por sprint / the model comes from the profile or the delegate key, travels as\n'
            printf 'COPILOT_MODEL (and COPILOT_AUTO_TIER when the profile declares it) together with\n'
            printf 'GLOT_ROOT, GLOT_MODULE_DIR, GLOT_DELEGATE_MODEL and GLOT_DELEGATE_EFFORT:\n'
            printf 'environment, not flags. `--model`/`GLOT_MODEL` and `--effort`/`GLOT_EFFORT` change it\n'
            printf 'for one run; `glot set antigravity-model|copilot-model <alias>` sets it per sprint\n'
            printf 'BYOK solo con --delegate open-router; effort incompatible bloquea / BYOK only with --delegate open-router; incompatible effort blocks\n'
            printf 'Entorno por ruta / route environment: GLOT_MODEL_AGY, GLOT_MODEL_COP (GLOT_MODEL), GLOT_MODEL_OR\n'
            printf 'Precedencia / precedence: flag > entorno/environment > estado/state > perfil/profile\n'
            printf 'Marcador opcional de flags / optional flag placeholder: {reasoning_args}\n'
            printf 'AI credits solo en validate nativo; caps personalizados son del autor / AI credits only in native validate; custom caps are author-owned\n'
            ;;
        use)
            printf 'glot use <lenguaje> <fase>/<módulo> [tipo] — sitúa el trabajo del sprint\n'
            printf '  valida contra .gitmodules y la especificación; con el árbol limpio\n'
            printf '  activa o crea la rama {tipo}/{fase}/{módulo} desde main y la publica\n'
            printf '  con -u; con trabajo sin confirmar solo informa (si ya estás en la rama,\n'
            printf '  la republica). Crea la carpeta del módulo si falta. Guarda el estado\n'
            printf '  e imprime la carpeta de la fase, que es donde te deja la capa cargada\n'
            printf 'glot use <language> <phase>/<module> [type] — locates the sprint work\n'
            printf '  validates against .gitmodules and the spec; with a clean tree it\n'
            printf '  activates or creates the {type}/{phase}/{module} branch from main and\n'
            printf '  publishes it with -u; with uncommitted work it only reports (if you are\n'
            printf '  already on the branch, it republishes it). Creates the module folder\n'
            printf '  when missing. Stores state and prints the phase folder, which is where\n'
            printf '  the loaded layer leaves you\n'
            printf 'El `cd` de la capa cargada (glot install) solo llega si el verbo corre en tu\n'
            printf 'shell: en una tubería (`glot use … | …`) corre en un subshell y el cd se queda\n'
            printf 'ahí —es una limitación de bash, no del verbo—. Sin capa, el cd lo hace tu shell:\n'
            printf "  cd \"\$(glot use …)\"\n"
            printf 'The `cd` of the loaded layer (glot install) only arrives when the verb runs in\n'
            printf 'your shell: inside a pipeline (`glot use … | …`) it runs in a subshell and the cd\n'
            printf 'stays there —a bash limitation, not the verb one—. Without the layer, your shell\n'
            printf 'does the cd:\n'
            printf 'Tipos / types: feat (por defecto/default), fix, docs, chore, refactor, test\n'
            printf 'Con el módulo ya cerrado hay que indicar el tipo / with a closed module the type must be given\n'
            printf 'Desde dentro de un submódulo se puede omitir el lenguaje / the language can be omitted inside a submodule\n'
            ;;
        scaffold)
            printf 'glot scaffold [lenguaje] [fase/módulo] — completa la base repetible del esqueleto\n'
            printf 'glot scaffold [language] [phase/module] — completes the repeatable scaffold base\n'
            printf 'Corre, en orden, las filas phase=scaffold de data/init_sequences.tsv, conserva los\n'
            printf 'archivos existentes y garantiza .gitignore. Si quedan ajustes que requieren\n'
            printf 'análisis, indica glot prompt scaffold. No escribe la suite ni confirma cambios.\n'
            printf 'Runs the phase=scaffold rows in order, preserves existing files and ensures\n'
            printf '.gitignore. If analysis is still required, it prints glot prompt scaffold.\n'
            printf 'It does not write the suite or commit changes.\n'
            ;;
        new)
            printf 'glot new [lenguaje] [fase/módulo] — inicializador y esqueleto del módulo\n'
            printf 'glot new [language] [phase/module] — initializer and module skeleton\n'
            printf 'Ejecuta el comando del catálogo en el directorio del módulo (que prepara\n'
            printf '`use`), crea las carpetas si el lenguaje no tiene herramienta y normaliza\n'
            printf 'lo que deja (aplanar el nido, quitar el .git anidado, descartar el vendoring\n'
            printf 'que el repositorio rechaza). No escribe la suite: eso es `glot prompt suite`\n'
            printf 'Runs the catalogue command in the module directory (prepared by `use`),\n'
            printf 'creates the folders when the language has no tool and normalises what it\n'
            printf 'leaves (flatten the nest, drop the nested .git, discard the vendoring the\n'
            printf 'repository rejects). It does not write the suite: that is `glot prompt suite`\n'
            printf 'Tipos / kinds: tool (ejecuta / runs), manual (carpetas / folders), deferred (agente / agent)\n'
            printf 'Códigos / codes: 0 correcto o skipped · 1 entorno · 4 el inicializador falló\n'
            ;;
        save)
            printf 'glot save <paso|alias> [lenguaje] [fase/módulo] [--cause "<texto>"] — commit guiado\n'
            printf 'glot save <step|alias> [language] [phase/module] [--cause "<text>"] — guided commit\n'
            printf 'El mensaje sale del catálogo de commits (la tabla del sprint en datos); no\n'
            printf 'se escribe a mano. Añade el submódulo al índice y confirma en el submódulo\n'
            printf 'The message comes from the commit catalogue (the sprint table in data); it\n'
            printf 'is not written by hand. It stages the submodule and commits in it\n'
            printf '%s\n' '--cause añade el cuerpo del commit (obligatoria en el retrabajo 4e/5b/5c);'
            printf '%s\n' '--causa se acepta como alias'
            printf '%s\n' '--cause adds the commit body (required in rework 4e/5b/5c);'
            printf '%s\n' '--causa is accepted as an alias'
            printf 'Pasos / steps: 4 (carpeta/module directory) · 4a (andamiaje/scaffold) · 4b (contrato/contract_stub) · 4c (suite) · 4d (construcción/build) · 4e (corrección/correct) · 5 (implementación) · 5b (defecto/fix) · 5c (reelaboración/refactor) · 7 · 8\n'
            printf 'Del monorepo / monorepo steps: 9 (puntero/pointer) · 10 (cierre/close), cada uno\n'
            printf 'con sus rutas: el submódulo, o roadmap + checklist + evidencia del módulo\n'
            printf 'Each with its own paths: the submodule, or roadmap + checklist + module evidence\n'
            printf 'No hace push / it does not push; `-n` imprime el plan / prints the plan\n'
            ;;
        finish)
            printf 'glot finish [lenguaje] [fase/módulo] — cierre del monorepo en un paso\n'
            printf 'glot finish [language] [phase/module] — monorepo closure in one step\n'
            printf 'Prepara y confirma el puntero (`save 9`) y registra el cierre\n'
            printf '(`close` + `save 10`), en la rama activa y sin abrir rama propia\n'
            printf 'Prepares and commits the pointer (`save 9`) and records the closure\n'
            printf '(`close` + `save 10`), on the active branch, opening no branch\n'
            printf 'Deja el estado en `target=monorepo`. Dos commits; el push es tuyo. Al terminar\n'
            printf '**limpia el estado del sprint** (salvo `antigravity-model` y `copilot-model`): para\n'
            printf 'el siguiente, `glot use`\n'
            printf 'It leaves the state in `target=monorepo`. Two commits; the push is yours. When\n'
            printf 'done it **clears the sprint state** (except `antigravity-model` and `copilot-model`):\n'
            printf 'for the next one, `glot use`\n'
            printf 'Códigos / codes: 0 correcto · 1 entorno o dato · 3 no se pudo escribir · 4 requisitos sin cumplir\n'
            ;;
        status)
            printf 'glot status [lenguaje] — submódulos, ramas y punteros\n'
            printf 'glot status [language] — submodules, branches and pointers\n'
            printf 'Solo lectura: una línea por lenguaje registrado, con su rama, el estado\n'
            printf 'del puntero (ok, differs, uninitialised, unknown) y el del árbol (clean, dirty)\n'
            printf 'Read-only: one line per registered language, with its branch, the pointer\n'
            printf 'state (ok, differs, uninitialised, unknown) and the worktree state\n'
            printf 'Sin resumen: los contadores son de `progress`. No muta nada y no necesita -n\n'
            printf 'No summary: counters belong to `progress`. It mutates nothing and needs no -n\n'
            printf 'Códigos / codes: 0 · 1 lenguaje no registrado · 2 uso\n'
            ;;
        artifacts)
            printf 'glot artifacts [lenguaje|language] — archivos versionados ignorados / tracked ignored files\n'
            printf 'Solo candidatos; no cambia ni oculta archivos. Imprime rutas o nothing.\n'
            printf 'Candidates only; it neither changes nor hides files. Prints paths or nothing.\n'
            ;;
        integrate)
            printf 'glot integrate [lenguaje] [fase/módulo] — integra el sprint localmente en main\n'
            printf 'glot integrate [language] [phase/module] — merges the sprint locally into main\n'
            printf 'Exige sprint y rama activos, árbol limpio y ninguna operación Git en curso.\n'
            printf 'Requires the active sprint branch, a clean worktree and no ongoing Git operation.\n'
            printf 'Sin push ni cd; ante conflicto conserva el merge para resolución manual. -n muestra el plan.\n'
            printf 'No push or cd; conflicts leave the merge for manual resolution. -n previews the plan.\n'
            printf 'Ejecuta desde fuera del submódulo o desde su raíz; la publicación es manual.\n'
            printf 'Run outside the submodule or at its root; publication is manual.\n'
            ;;
        pointer)
            printf 'glot pointer [lenguaje] [fase/módulo] — prepara el puntero del submódulo\n'
            printf 'glot pointer [language] [phase/module] — prepares the submodule pointer\n'
            printf 'Exige que el submódulo esté en su main y que su HEAD sea el de origin/main\n'
            printf '(fetch explícito): nunca se apunta a una rama de trabajo sin integrar\n'
            printf 'Requires the submodule to be on its main and its HEAD to be the origin/main\n'
            printf 'one (explicit fetch): a working branch is never pointed at\n'
            printf 'Añade el gitlink en la rama activa: no abre ni publica rama propia\n'
            printf 'Stages the gitlink on the active branch: it opens and publishes no branch\n'
            printf 'No confirma: lo hace `glot save 9`. Idempotente: si ya apunta, imprime nothing\n'
            printf 'It does not commit: `glot save 9` does. Idempotent: if already pointing, prints nothing\n'
            printf 'Códigos / codes: 0 preparado o nothing · 1 entorno o regla · 2 uso · 3 estado\n'
            ;;
        clean)
            printf 'glot clean [lenguaje] [fase/módulo] — artefactos del módulo y sync\n'
            printf 'glot clean [language] [phase/module] — module artefacts and sync\n'
            printf 'Borra lo que el propio .gitignore del lenguaje declara como artefacto\n'
            printf '(`git clean -Xfd`, nunca -x: lo no rastreado es trabajo del autor) y solo\n'
            printf 'dentro del directorio del módulo; luego sincroniza el submódulo\n'
            printf 'Removes what the language .gitignore declares as an artefact (`git clean -Xfd`,\n'
            printf 'never -x: untracked files are work of the author) and only inside the module\n'
            printf 'directory; then it syncs the submodule\n'
            printf 'Imprime las rutas borradas o nothing. Apoyo a los pasos 5–6 del sprint\n'
            printf 'Prints the removed paths or nothing. Support for sprint steps 5–6\n'
            printf 'Códigos / codes: 0 · 1 entorno · 2 uso\n'
            ;;
        install)
            printf 'glot install — copia estable, enlace, completado y bloque del rc\n'
            printf 'glot install — stable copy, symlink, completion and rc block\n'
            printf 'Copia `glot.sh`, `data/`, `prompts/` y `completions/` a ~/.local/share/glot,\n'
            printf 'deja `~/.local/bin/glot`, instala el completado de cada shell presente y\n'
            printf 'escribe un bloque del rc entre marcas (con bash, además, la capa cargable)\n'
            printf 'It copies glot.sh, data/, prompts/ and completions/ to ~/.local/share/glot,\n'
            printf 'leaves ~/.local/bin/glot, installs the completion of each shell present and\n'
            printf 'writes an rc block between markers (with bash, the loadable layer as well)\n'
            printf 'Idempotente y con -n. Rutas cambiables: GLOT_INSTALL_DIR, GLOT_INSTALL_BIN,\n'
            printf 'BASH_COMPLETION_DIR, ZSH_COMPLETION_DIR\n'
            printf 'Idempotent and -n aware. Paths can be changed with those variables\n'
            printf 'Códigos / codes: 0 instalado · 1 entorno · 2 uso · 3 no se pudo escribir\n'
            ;;
        uninstall)
            printf 'glot uninstall — deshace lo que dejó install\n'
            printf 'glot uninstall — undoes what install left behind\n'
            printf 'Quita el bloque de los rc, borra los completados, retira el enlace (solo si\n'
            printf 'es el nuestro) y la copia. Idempotente: sin nada instalado devuelve 0\n'
            printf 'It removes the rc blocks, deletes the completions, drops the symlink (only\n'
            printf 'when it is ours) and the copy. Idempotent: with nothing installed it returns 0\n'
            printf 'Códigos / codes: 0 · 1 entorno · 2 uso · 3 no se pudo borrar\n'
            ;;
        *)
            _glot_error "verbo desconocido / unknown verb: $1"
            _glot_hint
            return 2
            ;;
    esac
}

_glot_cmd_help() {
    if [[ $# -eq 0 ]]; then
        _glot_usage
        return 0
    fi
    _glot_help_verb "$1"
}

# --- catálogo (L2.5) --------------------------------------------------------

# El catálogo no adivina nombres: los convierte. Un id canónico (`data_structures_basics`)
# se proyecta a todas sus formas, y las divergencias legacy del módulo se resuelven
# sondeando el disco, no con una tabla completa.

_glot_kebab() { printf '%s\n' "${1//_/-}"; }

# _glot_gitmodules_list — lenguajes registrados en .gitmodules, una ruta por línea.
_glot_gitmodules_list() {
    local root=""

    root="$(_glot_repo_root)" || return 1
    [[ -f "$root/.gitmodules" ]] || return 1

    git -C "$root" config --file "$root/.gitmodules" --get-regexp '\.path$' 2>/dev/null |
        awk '{print $NF}'
}

# _glot_langs — lenguajes registrados en .gitmodules, ordenados en LC_ALL=C.
_glot_langs() {
    _glot_gitmodules_list | LC_ALL=C sort
}

# _glot_data_dir — directorio del catálogo de datos. `GLOT_DATA_DIR` lo redirige,
# como `GLOT_TOOLCHAINS_FILE` redirige el de toolchains: sirve para pruebas y para
# el laboratorio, donde el dato se sustituye por uno sintético.
_glot_data_dir() {
    local dir=""

    if [[ -n "${GLOT_DATA_DIR:-}" && -d "$GLOT_DATA_DIR" ]]; then
        printf '%s\n' "$GLOT_DATA_DIR"
        return 0
    fi

    for dir in "$GLOT_SCRIPT_DIR/data" "$GLOT_SCRIPT_DIR/../data"; do
        if [[ -r "$dir/languages.tsv" ]]; then
            printf '%s\n' "$dir"
            return 0
        fi
    done

    return 1
}

# _glot_data_file — catálogo de datos del tooling (una fila por lenguaje).
# Se busca junto al script vivo y también un nivel arriba, para que un snapshot
# de versions/ pueda imprimir el autocompletado junto al glot.sh que lo acompaña.
_glot_data_file() {
    local dir=""

    dir="$(_glot_data_dir)" || return 1
    printf '%s\n' "$dir/languages.tsv"
}

# _glot_sequences_file <lenguaje> — archivo de secuencias de inicialización
# (v1.1.0; esquema v2 desde la 2.0.0): una fila por paso, con su fase (`new` o
# `scaffold`). Es la **única** fuente del esqueleto: `languages.tsv` solo guarda el
# tipo, el comando de pruebas y el verificador.
_glot_sequences_file() {
    local dir=""

    dir="$(_glot_data_dir)" || return 1
    [[ -r "$dir/init_sequences.tsv" ]] || return 1
    printf '%s\n' "$dir/init_sequences.tsv"
}

# _glot_completion_file <shell> — guion de autocompletado de ese shell.
_glot_completion_file() {
    local shell="$1"
    local dir=""

    for dir in "$GLOT_SCRIPT_DIR/completions" "$GLOT_SCRIPT_DIR/../completions"; do
        if [[ -r "$dir/glot.$shell" ]]; then
            printf '%s\n' "$dir/glot.$shell"
            return 0
        fi
    done

    return 1
}

# _glot_toolchains_file — catálogo de toolchains: una fila por lenguaje con el comando que
# imprime su versión y la **serie verificada** en este entorno. `GLOT_TOOLCHAINS_FILE` lo
# sobreescribe, como el estado: sirve para probar el bloque de `doctor` sin tocar el dato.
_glot_toolchains_file() {
    local dir=""

    if [[ -n "${GLOT_TOOLCHAINS_FILE:-}" ]]; then
        printf '%s\n' "$GLOT_TOOLCHAINS_FILE"
        return 0
    fi

    for dir in "$GLOT_SCRIPT_DIR/data" "$GLOT_SCRIPT_DIR/../data"; do
        if [[ -r "$dir/toolchains.tsv" ]]; then
            printf '%s\n' "$dir/toolchains.tsv"
            return 0
        fi
    done

    return 1
}

# _glot_toolchains_list — filas del catálogo tal cual: lenguaje<TAB>comando<TAB>serie.
_glot_toolchains_list() {
    local file=""
    local line=""

    file="$(_glot_toolchains_file)" || return 1

    while IFS= read -r line || [[ -n "$line" ]]; do
        [[ -z "$line" || "$line" == '#'* ]] && continue
        printf '%s\n' "$line"
    done <"$file"
}

# _glot_version_seen <texto> — primera versión que aparece en la salida de un comando:
# dígitos y puntos (`3.4.3`, `2026.07`, `2201.13.4`) o solo dígitos cuando el ecosistema
# numera así (`erlang` declara su OTP como `29`). Vacío si no hay ninguna.
_glot_version_seen() {
    printf '%s\n' "$1" | grep -oE '[0-9]+(\.[0-9]+)*' | head -1
}

# _glot_tool_of <comando> — ejecutable que hay que tener para que la fila valga: el primer
# token y, si la fila usa una tubería, el comando que va detrás, que es la herramienta de
# verdad (`echo 'puts $tcl_version' | tclsh` necesita `tclsh`, no `echo`).
_glot_tool_of() {
    local cmd="$1"
    local tool=""

    if [[ "$cmd" == *'|'* ]]; then
        tool="${cmd##*|}"
        tool="${tool#"${tool%%[![:space:]]*}"}"
    else
        tool="$cmd"
    fi

    printf '%s\n' "${tool%% *}"
}

# _glot_lang_field <lenguaje> <campo> — campo del catálogo de datos:
# 1 lenguaje · 2 tipo · 3 pruebas · 4 verificador.
_glot_lang_field() {
    local lang="$1"
    local field="$2"
    local file=""
    local line=""

    file="$(_glot_data_file)" || return 1

    while IFS= read -r line; do
        if [[ "${line%%$'\t'*}" == "$lang" ]]; then
            printf '%s\n' "$line" | cut -f"$field"
            return 0
        fi
    done <"$file"

    return 1
}

# _glot_native_test <lenguaje> — comando nativo de pruebas, que consume `test` (L3).
_glot_native_test() {
    _glot_lang_field "$1" 3
}

# _glot_init_kind <lenguaje> — tipo de inicialización (columna 2 del catálogo):
#   tool   — hay herramienta y su comando se ejecuta tal cual
#   manual — no hay herramienta; se crean las carpetas del esqueleto
_glot_init_kind() {
    _glot_lang_field "$1" 2
}

# _glot_init_sequence <lenguaje> — pasos de la secuencia de inicialización de ese
# lenguaje, en orden, como `orden<TAB>directorio<TAB>modo<TAB>comando<TAB>respuestas<TAB>completado`.
# Sale con 1 si el lenguaje no aparece: el único sitio donde se declara el esqueleto es
# `init_sequences.tsv` (v2), así que una fila ausente es un catálogo incompleto.
_glot_init_sequence() {
    local lang="$1"
    local sp="$2"
    local file=""
    local bad=0

    file="$(_glot_sequences_file)" || return 1
    # v2: el esquema es language|phase|order|cwd|mode|command|requirement|expect_answers|completion.
    # La fase (`new` o `scaffold`) filtra las filas, `order` las resuelve en secuencia y una
    # fila con `cwd` o `mode` fuera de catálogo es un catálogo mal formado (no se adivina).
    awk -F'\t' -v lang="$lang" -v sp="$sp" '
        $1 == lang && $2 == sp {
            if (NF < 9 || ($4 != "module" && $4 != "phase") || ($5 != "run" && $5 != "expect" && $5 != "manual")) {
                print "init_sequences.tsv: fila mal formada / malformed row: " $0 > "/dev/stderr"
                bad = 1
                next
            }
            print $3 "\t" $4 "\t" $5 "\t" $6 "\t" $8 "\t" $9
        }
        END { exit bad }
    ' "$file" | sort -n -k1,1
}

# _glot_init_sequence_has <lenguaje> — ¿el lenguaje tiene secuencia declarada?
_glot_init_sequence_has() {
    [[ -n "$(_glot_init_sequence "$1")" ]]
}

# _glot_init_completion_report <pasos> <module> — lo que hay que completar **a mano**
# después de la secuencia, en un solo bloque y al final. Impreso dentro del bucle se lo
# come la salida de los propios comandos, y ese completado es justo lo que el autor tiene
# que hacer después: medido el 2026-09-26, el `tests/alire.toml` de Ada quedó sin
# `[[depends-on]]`, `[[pins]]` ni `aunit` hasta aplicarlo a mano. `pasos` es la lista
# `dir<TAB>modo<TAB>comando<TAB>respuestas<TAB>completado`; `-` en la última no se nombra.
_glot_init_completion_report() {
    local steps="$1"
    local module="$2"
    local sdir=""
    local smode=""
    local scmd=""
    local sanswers=""
    local scomplete=""
    local note=""
    local order=0
    local pending=""

    while IFS=$'\t' read -r sdir smode scmd sanswers scomplete; do
        [[ -n "$sdir" ]] || continue
        order=$((order + 1))
        [[ -n "$scomplete" && "$scomplete" != "-" ]] || continue
        note="${scomplete//\{module\}/$module}"
        note="${note//\{Module\}/$(_glot_pascal "$module")}"
        pending+="$order"$'\t'"$note"$'\n'
    done <<<"$steps"

    [[ -n "$pending" ]] || return 0

    _glot_info 'queda por completar / left to complete:'
    while IFS=$'\t' read -r order note; do
        [[ -n "$order" ]] || continue
        _glot_info "  [$order] $note"
    done <<<"$pending"

    return 0
}

# _glot_expect_run <comando> <respuestas> — ejecuta un inicializador interactivo
# conduciéndolo con `expect`. Las respuestas llegan separadas por `|` y en orden;
# `-` o `<default>` pulsan Enter (aceptan el valor por defecto) y `-` en una
# posición sin más respuestas también. Sin `expect` instalado no se adivina: error.
# El comando debe ser simple (sin metacaracteres de shell); si no, se declara en
# la normalización del lenguaje.
_glot_expect_run() {
    local cmd="$1"
    local answers="$2"
    local script=""
    local token=""
    local list=""

    if ! command -v expect >/dev/null 2>&1; then
        _glot_error "falta expect para conducir el inicializador / expect is required: $cmd"
        _glot_info 'instálalo o escribe el esqueleto a mano / install it or write the scaffold by hand'
        return 1
    fi

    script="$(mktemp "${TMPDIR:-/tmp}/glot-expect.XXXXXX")" || return 1

    local IFS='|'
    for token in $answers; do
        case "$token" in
            '-' | '<default>' | '<defecto>' | '<vacío>' | '<vacio>' | '<empty>' | '')
                list+=' ""'
                ;;
            *)
                token="${token//\\/\\\\}"
                token="${token//\"/\\\"}"
                list+=" \"$token\""
                ;;
        esac
    done
    unset IFS

    {
        printf 'set timeout 300\n'
        printf 'set answers [list%s]\n' "$list"
        printf 'set i 0\n'
        printf 'spawn %s\n' "$cmd"
        printf 'expect {\n'
        printf '    -re {Choices:} { send "\\r"; exp_continue }\n'
        printf '    -re {\\[[^]]*\\]\\s*$} { send "\\r"; exp_continue }\n'
        printf '    -re {:\\s*$} { if {$i < [llength $answers]} { send "[lindex $answers $i]\\r"; incr i } else { send "\\r" }; exp_continue }\n'
        printf '    timeout { puts "glot: expect timeout"; exit 1 }\n'
        printf '    eof\n'
        printf '}\n'
    } >"$script" || {
        rm -f -- "$script"
        return 1
    }

    expect -f "$script"
    local rc=$?
    rm -f -- "$script"
    return $rc
}

# _glot_commits_file — convención de mensajes de commit del repositorio, en datos y
# no dentro del script: una deriva entre la tabla del sprint y el catálogo se detecta
# en el harness, no en el commit.
_glot_commits_file() {
    local dir=""

    for dir in "$GLOT_SCRIPT_DIR/data" "$GLOT_SCRIPT_DIR/../data"; do
        if [[ -r "$dir/commits.tsv" ]]; then
            printf '%s\n' "$dir/commits.tsv"
            return 0
        fi
    done

    return 1
}

# _glot_commits_list — pasos del catálogo tal cual: paso<TAB>alias<TAB>ámbito<TAB>mensaje.
_glot_commits_list() {
    local file=""
    local line=""

    file="$(_glot_commits_file)" || return 1

    while IFS= read -r line || [[ -n "$line" ]]; do
        [[ -z "$line" || "$line" == '#'* ]] && continue
        printf '%s\n' "$line"
    done <"$file"
}

# _glot_commit_line <paso|alias> — línea del catálogo de commits. El paso del sprint
# (`4a`) y el nombre del encargo (`suite`) son la misma cosa vista desde dos sitios.
_glot_commit_line() {
    local want="$1"
    local line=""
    local step=""
    local alias=""

    while IFS= read -r line; do
        step="${line%%$'\t'*}"
        alias="$(printf '%s\n' "$line" | cut -f2)"
        if [[ "$step" == "$want" || "$alias" == "$want" ]]; then
            printf '%s\n' "$line"
            return 0
        fi
    done < <(_glot_commits_list)

    return 1
}

# _glot_commit_field <paso|alias> <campo> — campo del catálogo de commits:
# 1 paso · 2 alias (encargo) · 3 ámbito (submodule|monorepo) · 4 mensaje.
_glot_commit_field() {
    _glot_commit_line "$1" | cut -f"$2"
}

# _glot_lang_from_path <raíz> — lenguaje deducido del directorio actual, si estamos
# dentro de un submódulo. Usa la raíz de git del directorio actual, así que funciona
# también entrando por un enlace simbólico.
_glot_lang_from_path() {
    local root="$1"
    local top=""
    local rel=""

    top="$(git rev-parse --show-toplevel 2>/dev/null || true)"
    [[ -n "$top" ]] || return 1

    rel="${top#"$root"/}"
    [[ "$rel" != "$top" ]] || return 1
    printf '%s\n' "${rel%%/*}"
}

# _glot_title <id> — forma legible: data_structures -> Data Structures.
_glot_title() {
    local word=""
    local out=""

    for word in ${1//_/ }; do
        out+="${word^} "
    done

    printf '%s\n' "${out% }"
}

# _glot_doc_stem <id> — nombre del módulo dentro de la especificación:
# data_structures -> Data_Structures. `unit_test` es la única excepción legacy: su
# documento es 03_Unit_Test_Calculator.md.
_glot_doc_stem() {
    case "$1" in
        unit_test) printf 'Unit_Test_Calculator\n' ;;
        *) printf '%s\n' "$(_glot_title "$1")" | tr ' ' '_' ;;
    esac
}

# _glot_spec_path <raíz> <fase> <id> — ruta relativa de la especificación del módulo.
# El prefijo NN_ se lee del disco, no se codifica, y la comparación del nombre no
# distingue mayúsculas (`etl_basico` encuentra `14_ETL_Basico.md`). Cero
# coincidencias (falta el documento) o más de una (nombre ambiguo) son error.
_glot_spec_path() {
    local root="$1"
    local phase="$2"
    local id="$3"
    local dir="$root/docs/core/$phase"
    local stem=""
    local want=""
    local file=""
    local base=""
    local hits=0
    local found=""

    [[ -d "$dir" ]] || return 1

    stem="$(_glot_doc_stem "$id")"
    want="${stem,,}"

    for file in "$dir/"*.md; do
        [[ -e "$file" ]] || continue
        base="$(basename -- "$file")"
        base="${base#[0-9][0-9]_}"
        base="${base%.md}"
        [[ "${base,,}" == "$want" ]] || continue
        found="docs/core/$phase/$(basename -- "$file")"
        hits=$((hits + 1))
    done

    ((hits == 1)) || return 1
    printf '%s\n' "$found"
}

# _glot_canon_module <raíz> <fase> <nombre> — id canónico del módulo. Acepta lo que
# escriba el autor (el id del roadmap, el nombre real de la carpeta o una carpeta
# anidada) y devuelve el id del roadmap: `helloworld` -> `hello_world`,
# `unit_test/calculator` -> `unit_test`.
_glot_canon_module() {
    local root="$1"
    local phase="$2"
    local raw="$3"
    local alias=""
    local candidate=""

    case "$raw" in
        helloworld) alias="hello_world" ;;
        hellouser) alias="hello_user" ;;
    esac

    for candidate in "$raw" "$alias" "${raw%%/*}"; do
        [[ -n "$candidate" ]] || continue
        if _glot_spec_path "$root" "$phase" "$candidate" >/dev/null; then
            printf '%s\n' "$candidate"
            return 0
        fi
    done

    return 1
}

# _glot_module_folder <raíz> <lenguaje> <fase> <id> — carpeta del módulo tal como
# existe en ese lenguaje (puede ser una subcarpeta). Sondea de la forma más
# especifica a la más general y cubre los dos casos legacy: `unit_test/calculator`
# (donde vive el código) y `helloworld`/`hellouser` (49 lenguajes; Ada usa el id).
_glot_module_folder() {
    local root="$1"
    local lang="$2"
    local phase="$3"
    local id="$4"
    local base="$root/$lang/core/$phase"
    local candidate=""

    for candidate in "$id/calculator" "$id" "${id//_/}"; do
        if [[ -d "$base/$candidate" ]]; then
            printf '%s\n' "$candidate"
            return 0
        fi
    done

    return 1
}

# _glot_module_dir <raíz> <lenguaje> <fase> <id> — directorio de trabajo del módulo
# (donde viven `src/` y la suite). Si la carpeta no existe todavía, devuelve la ruta
# convencional, que es la que `use` creará.
_glot_module_dir() {
    local root="$1"
    local lang="$2"
    local phase="$3"
    local id="$4"
    local folder=""

    folder="$(_glot_module_folder "$root" "$lang" "$phase" "$id" || printf '%s' "$id")"
    printf '%s\n' "$root/$lang/core/$phase/$folder"
}

# _glot_pascal <id> — forma PascalCase del id: naive_sort -> NaiveSort.
_glot_pascal() {
    local title=""

    title="$(_glot_title "$1")"
    printf '%s\n' "${title// /}"
}

# _glot_expand_command <directorio> <id> <plantilla> — resuelve los marcadores de la
# plantilla: `{module}` (id), `{Module}` (PascalCase) y `{suite}` (archivo de suite).
# `{suite}` se deduce del propio patrón: del token que lo contiene se toman el prefijo
# y el sufijo (`test/{suite}.vala` -> `test/*.vala`, `{suite}_guile.scm` ->
# `*_guile.scm`), se busca en el directorio efectivo —el del `cd` inicial, si lo hay—
# y se exige una única coincidencia que además nombre al módulo.
_glot_expand_command() {
    local dir="$1"
    local id="$2"
    local template="$3"
    local cmd="$template"
    local root=""
    local root_shell=""
    local effdir=""
    local prefix=""
    local suffix=""
    local file=""
    local base=""
    local norm=""
    local want=""
    local -a hits=()
    local -a named=()

    cmd="${cmd//\{module\}/$id}"
    cmd="${cmd//\{Module\}/$(_glot_pascal "$id")}"
    if [[ "$cmd" == *'{root}'* ]]; then
        root="$(_glot_repo_root)" || return 1
        printf -v root_shell '%q' "$root"
        while [[ "$cmd" == *'{root}'* ]]; do
            cmd="${cmd%%\{root\}*}${root_shell}${cmd#*\{root\}}"
        done
    fi

    [[ "$cmd" == *'{suite}'* ]] || {
        printf '%s\n' "$cmd"
        return 0
    }

    effdir="$dir"
    if [[ "$cmd" =~ ^cd[[:space:]]+([^[:space:]\&]+)[[:space:]]+\&\&[[:space:]]+ ]]; then
        effdir="$dir/${BASH_REMATCH[1]}"
    fi

    prefix="${cmd%%\{suite\}*}"
    prefix="${prefix##*[[:space:]]}"
    suffix="${cmd#*\{suite\}}"
    suffix="${suffix%%[[:space:]]*}"

    for file in "$effdir/$prefix"*"$suffix"; do
        [[ -f "$file" ]] || continue
        base="$(basename -- "$file")"
        hits+=("$base")
    done

    if (( ${#hits[@]} == 0 )); then
        _glot_error "no se encontró la suite / suite not found: $effdir/$prefix*$suffix"
        return 1
    fi

    if (( ${#hits[@]} > 1 )); then
        want="${id//[-_]/}"
        want="${want,,}"
        for base in "${hits[@]}"; do
            norm="${base//[-_]/}"
            norm="${norm,,}"
            [[ "$norm" == *"$want"* ]] && named+=("$base")
        done
        (( ${#named[@]} == 1 )) && hits=("${named[0]}")
    fi

    if (( ${#hits[@]} != 1 )); then
        _glot_error "suite ambigua / ambiguous suite: ${hits[*]}"
        return 1
    fi

    base="${hits[0]}"
    base="${base%"$suffix"}"
    printf '%s\n' "${cmd//\{suite\}/$base}"
}

# _glot_status_name <marca> — traduce la marca del roadmap a una palabra estable.
# Las marcas se escriben por bytes a propósito: el parser no depende de que el
# emoji sobreviva a un editor, y si no lo reconoce lo dice en vez de adivinar.
_glot_status_name() {
    case "$1" in
        $'\xe2\x9c\x85') printf 'done\n' ;;            # ✅
        $'\xf0\x9f\x94\x84') printf 'in_progress\n' ;; # 🔄
        $'\xf0\x9f\x93\x8b') printf 'planned\n' ;;     # 📋
        $'\xe2\x8f\xb3') printf 'pending\n' ;;         # ⏳
        *) return 1 ;;
    esac
}

# _glot_roadmap_modules — módulos de `core` del bloque de contadores de
# docs/ROADMAP.md, que es la fuente de verdad del estado. Una línea por módulo:
#   fase<TAB>modulo<TAB>estado<TAB>hechos<TAB>total<TAB>listados
# El estado sale de la marca; si falta, se deduce del contador `X/N`. `listados` es
# cuántos lenguajes nombra la lista entre paréntesis (`-` si no hay lista), que sirve
# para detectar un contador que contradice su propia lista. Una línea de `core.*`
# que no se entienda es un error: nunca se inventa un recuento.
_glot_roadmap_modules() {
    local root=""
    local file=""
    local line=""
    local id=""
    local rest=""
    local tok=""
    local inner=""
    local commas=""
    local phase=""
    local module=""
    local status=""
    local listados="-"
    local done=0
    local total=0

    root="$(_glot_repo_root)" || return 1
    file="$root/docs/ROADMAP.md"
    [[ -r "$file" ]] || return 1

    while IFS= read -r line; do
        [[ "$line" == core.* ]] || continue
        id="${line%%[[:space:]]*}"
        # Un id ilegible se avisa: saltarlo en silencio hacía que el módulo desapareciera del
        # catálogo sin decir nada (medido el 2026-09-27: `data_structures_basics` con la marca
        # pegada al id dejó de ofrecerse en `glot modules`, `glot use` y `progress`).
        if [[ ! "$id" =~ ^core\.[a-z_]+\.[a-z_0-9]+$ ]]; then
            _glot_warn "línea del roadmap ilegible / unreadable roadmap line: $id"
            _glot_info '  esperado / expected: core.{fase}.{módulo} con un espacio antes de la marca / core.{phase}.{module} with a space before the mark'
            continue
        fi

        rest="${line#"$id"}"
        rest="${rest#"${rest%%[![:space:]]*}"}"
        tok="${rest%%[[:space:]]*}"

        status=""
        if ! status="$(_glot_status_name "$tok")"; then
            status=""
        fi

        done=0
        total=0
        if [[ "$rest" =~ ([0-9]+)/([0-9]+) ]]; then
            done="${BASH_REMATCH[1]}"
            total="${BASH_REMATCH[2]}"
        fi

        listados="-"
        if ((total > 0)) && [[ "$rest" == *"("*")"* ]]; then
            inner="${rest#*(}"
            inner="${inner%%)*}"
            if [[ "$inner" == *,* ]]; then
                commas="${inner//[^,]/}"
                listados="$((${#commas} + 1))"
            fi
        fi

        if [[ -z "$status" ]]; then
            if ((total == 0)); then
                _glot_error "línea del roadmap no reconocida / unrecognised roadmap line: $id"
                return 1
            fi
            if ((done == total)); then
                status="done"
            elif ((done > 0)); then
                status="in_progress"
            else
                status="planned"
            fi
        fi

        phase="${id#core.}"
        phase="${phase%%.*}"
        module="${id##*.}"
        printf '%s\t%s\t%s\t%s\t%s\t%s\n' \
            "$phase" "$module" "$status" "$done" "$total" "$listados"
    done <"$file"
}

# --- asignación (L2) --------------------------------------------------------

# _glot_cmd_use <lenguaje> <fase>/<módulo> [tipo] — sitúa el trabajo del sprint:
# valida y, con el árbol limpio, activa o crea la rama {tipo}/{fase}/{módulo} desde
# main y la publica con upstream; con trabajo sin confirmar solo informa (salvo que
# ya estés en la rama, que se republica). Guarda el estado e imprime la carpeta de la
# **fase**, que es donde deja al autor la capa cargable: el andamiaje del paso 4a se
# ejecuta desde ahí cuando el generador del lenguaje crea la carpeta del proyecto, y
# `new` es quien baja al módulo. No implementa, no genera esqueleto y no toca el monorepo.
_glot_cmd_use() {
    local -a pos=()
    local arg=""
    local lang=""
    local target=""
    local kind="feat"
    local phase=""
    local module=""
    local root=""
    local sub=""
    local folder=""
    local module_dir=""
    local spec=""
    local branch=""
    local current=""
    local dirty=""
    local dirty_work=""
    local pair=""
    local branch_exists=0
    local module_exists=0
    local kind_given=0

    # 1. Argumentos: rechaza opciones y decide qué es cada posición.
    for arg in "$@"; do
        case "$arg" in
            -*)
                _glot_error "opción desconocida / unknown option: $arg"
                _glot_hint
                return 2
                ;;
        esac
        pos+=("$arg")
    done

    case "${#pos[@]}" in
        1)
            [[ "${pos[0]}" == */* ]] || {
                _glot_error "faltan argumentos / missing arguments"
                _glot_error "uso / usage: glot use <lenguaje> <fase>/<módulo> [tipo]"
                _glot_hint
                return 2
            }
            target="${pos[0]}"
            ;;
        2)
            if [[ "${pos[0]}" == */* ]]; then
                target="${pos[0]}"
                kind="${pos[1]}"
                kind_given=1
            else
                lang="${pos[0]}"
                target="${pos[1]}"
            fi
            ;;
        3)
            lang="${pos[0]}"
            target="${pos[1]}"
            kind="${pos[2]}"
            kind_given=1
            ;;
        *)
            _glot_error "uso / usage: glot use <lenguaje> <fase>/<módulo> [tipo]"
            _glot_hint
            return 2
            ;;
    esac

    case "$kind" in
        feat | fix | docs | chore | refactor | test) ;;
        *)
            _glot_error "tipo no permitido / type not allowed: $kind"
            _glot_info "permitidos / allowed: feat, fix, docs, chore, refactor, test"
            return 2
            ;;
    esac

    phase="${target%%/*}"
    module="${target#*/}"
    if [[ -z "$phase" || -z "$module" || "$phase" == "$target" ]]; then
        _glot_error "fase/módulo mal formados / malformed phase/module: $target"
        _glot_info "formato esperado / expected format: algorithms/naive_sort"
        return 2
    fi

    # 2. Entorno y catálogo: todo se valida antes de tocar nada.
    root="$(_glot_repo_root)" || {
        _glot_error "no se detectó la raíz del monorepo / monorepo root not detected"
        return 1
    }

    if [[ -z "$lang" ]]; then
        lang="$(_glot_lang_from_path "$root")" || {
            _glot_error "no estás dentro de un submódulo; indica el lenguaje / not inside a submodule; name the language"
            return 1
        }
    fi

    if ! _glot_gitmodules_list | grep -qx -- "$lang"; then
        _glot_error "lenguaje no registrado en .gitmodules / language not in .gitmodules: $lang"
        return 1
    fi

    sub="$root/$lang"
    if [[ ! -e "$sub/.git" ]]; then
        _glot_error "submódulo sin inicializar / submodule not initialised: $lang"
        _glot_info "prueba / try: git submodule update --init -- $lang"
        return 1
    fi

    if [[ ! -d "$sub/core/$phase" ]]; then
        _glot_error "fase inexistente / missing phase: $phase"
        return 1
    fi

    # El módulo se normaliza al id canónico del roadmap: el autor puede escribir el
    # id (`hello_world`) o el nombre real de la carpeta (`helloworld`), y las carpetas
    # anidadas se resuelven por el id de su módulo.
    if ! module="$(_glot_canon_module "$root" "$phase" "$module")"; then
        _glot_error "especificación ausente / missing specification: docs/core/$phase/…_$module.md"
        _glot_info "mira el catálogo / check the catalogue: glot modules $phase"
        return 1
    fi

    spec="$(_glot_spec_path "$root" "$phase" "$module")" || {
        _glot_error "especificación ausente / missing specification: docs/core/$phase/…_$module.md"
        return 1
    }

    folder="$(_glot_module_folder "$root" "$lang" "$phase" "$module" || printf '%s' "$module")"
    phase_dir="$sub/core/$phase"
    module_dir="$phase_dir/$folder"
    branch="$kind/$phase/$(_glot_kebab "$module")"
    current="$(git -C "$sub" symbolic-ref --short -q HEAD || true)"
    if git -C "$sub" show-ref --verify --quiet "refs/heads/$branch"; then
        branch_exists=1
    fi

    # El directorio puede existir ya: se está trabajando en el módulo o está cerrado.
    # En ese caso no hay esqueleto que crear y solo se avisa, sin bloquear.
    if [[ -d "$module_dir" ]]; then
        module_exists=1
    elif [[ -e "$module_dir" ]]; then
        _glot_error "la ruta del módulo existe y no es un directorio / module path exists and is not a directory: $module_dir"
        return 1
    fi

    # El propio directorio del módulo no cuenta como suciedad: dentro de él, un
    # árbol sucio es el estado normal de un sprint en curso (reanudar tras una
    # jornada, un corte de luz o una implementación a medias).
    dirty="$(git -C "$sub" status --porcelain 2>/dev/null | grep -vE "core/$phase/$folder(/|\$)" || true)"
    if [[ -n "$dirty" ]]; then
        _glot_error "el submódulo tiene cambios sin confirmar fuera del módulo / submodule has uncommitted changes outside the module"
        _glot_info "$dirty"
        return 1
    fi

    # Descartado lo anterior, cualquier resto de suciedad está dentro del módulo:
    # trabajo de un sprint a medias. `use` lo respeta y nunca crea ni cambia ramas
    # con trabajo sin confirmar.
    dirty_work="$(git -C "$sub" status --porcelain 2>/dev/null || true)"

    # 3. Ensayo: imprime el plan y no toca ni git ni el estado.
    if ((_glot_dry_run)); then
        if ((module_exists)); then
            _glot_warn "el módulo ya existe, no se genera esqueleto / module already exists, no scaffolding: $module_dir"
            if [[ "$current" == "$branch" ]]; then
                printf 'git -C %s push -u origin %s\n' "$sub" "$branch"
            elif ((branch_exists)) && [[ -z "$dirty_work" ]]; then
                printf 'git -C %s switch %s\n' "$sub" "$branch"
                printf 'git -C %s push -u origin %s\n' "$sub" "$branch"
            elif [[ -n "$dirty_work" ]]; then
                printf '# sin pasos: hay trabajo sin confirmar / no steps: there is uncommitted work\n'
            elif ((kind_given)); then
                printf 'git -C %s switch -c %s main\n' "$sub" "$branch"
                printf 'git -C %s push -u origin %s\n' "$sub" "$branch"
            else
                printf '# sin pasos: módulo cerrado y sin tipo / no steps: closed module and no type\n'
            fi
        else
            if ((branch_exists)); then
                printf 'git -C %s switch %s\n' "$sub" "$branch"
            else
                printf 'git -C %s switch -c %s main\n' "$sub" "$branch"
            fi
            printf 'git -C %s push -u origin %s\n' "$sub" "$branch"
            printf 'mkdir -p %s\n' "$module_dir"
        fi
        printf 'lang=%s\n' "$lang"
        printf 'phase=%s\n' "$phase"
        printf 'module=%s\n' "$module"
        printf 'branch=%s\n' "$branch"
        printf 'spec=%s\n' "$spec"
        printf 'repo=%s\n' "$lang"
        return 0
    fi

    # 4. Dos preguntas deciden todo: ¿existe el módulo? ¿existe la rama objetivo?
    #    Regla de oro: con trabajo sin confirmar, `use` no crea ni cambia ramas,
    #    solo informa; con el árbol limpio, situarse es seguro.
    #    - módulo NUEVO: se cambia a su rama, creada desde main, se publica con
    #      upstream y se crea el directorio del módulo (vacío: el esqueleto del
    #      lenguaje es de `new`, v0.9.0);
    #    - módulo EXISTENTE: la carpeta ya está, no hay esqueleto que crear. Si ya
    #      estás en la rama, se republica (el push no toca el árbol de trabajo, así
    #      que reanudar con trabajo a medias es seguro); con el árbol limpio se
    #      activa la rama existente o se abre una de mantenimiento cuando el módulo
    #      ya está cerrado y se indica el tipo.
    if ((module_exists)); then
        _glot_warn "el módulo ya existe, no se genera esqueleto / module already exists, no scaffolding: $module_dir"

        if [[ "$current" == "$branch" ]]; then
            _glot_info "rama ya activa / branch already active: $branch"
            if ! git -C "$sub" push -q -u origin "$branch" 2>/dev/null; then
                _glot_error "no se pudo publicar la rama / cannot publish branch: $branch"
                _glot_info "la rama local existe; revisa el remoto / the local branch exists; check the remote"
                return 1
            fi
            _glot_info "publicada / published: origin/$branch"
        elif ((branch_exists)) && [[ -z "$dirty_work" ]]; then
            if ! git -C "$sub" switch -q "$branch" 2>/dev/null; then
                _glot_error "no se pudo activar la rama / cannot switch to branch: $branch"
                return 1
            fi
            _glot_info "rama activada / branch activated: ${current:-detached} → $branch"
            if ! git -C "$sub" push -q -u origin "$branch" 2>/dev/null; then
                _glot_error "no se pudo publicar la rama / cannot publish branch: $branch"
                return 1
            fi
            _glot_info "publicada / published: origin/$branch"
        elif ((branch_exists)); then
            _glot_warn "existe la rama $branch, pero no estás en ella / branch $branch exists, but you are not on it"
            _glot_info "hay trabajo sin confirmar: use no cambia de rama / there is uncommitted work: use does not switch branches"
            _glot_info "actual / current: ${current:-detached}; cámbiate tú / switch yourself: git -C $sub switch $branch"
        elif [[ -n "$dirty_work" ]]; then
            _glot_warn "trabajo sin confirmar y la rama no existe / uncommitted work and the branch does not exist: $branch"
            _glot_info "use no crea ni cambia nada; confirma o publica tu trabajo / use creates and changes nothing; commit or publish your work"
            _glot_info "actual / current: ${current:-detached}; listo cuando quieras / ready when you want: git -C $sub switch -c $branch"
        elif ((kind_given)); then
            if git -C "$sub" switch -q -c "$branch" main 2>/dev/null; then
                _glot_info "rama creada desde main / branch created from main: $branch"
            elif git -C "$sub" switch -q -c "$branch" 2>/dev/null; then
                _glot_warn "no hay rama main; la rama nace de ${current:-HEAD} / no main branch; branch created from ${current:-HEAD}"
            else
                _glot_error "no se pudo crear la rama / cannot create branch: $branch"
                return 1
            fi
            if ! git -C "$sub" push -q -u origin "$branch" 2>/dev/null; then
                _glot_error "no se pudo publicar la rama / cannot publish branch: $branch"
                return 1
            fi
            _glot_info "publicada / published: origin/$branch"
        else
            _glot_warn "el módulo ya está cerrado y no se indicó tipo / the module is already closed and no type was given"
            _glot_info "indica el tipo de trabajo / name the kind of work: glot use $lang $target test|fix|refactor|docs|chore"
        fi
    else
        if ((branch_exists)); then
            if ! git -C "$sub" switch -q "$branch" 2>/dev/null; then
                _glot_error "no se pudo activar la rama / cannot switch to branch: $branch"
                return 1
            fi
            _glot_info "rama existente activada / existing branch activated: $branch"
        elif git -C "$sub" switch -q -c "$branch" main 2>/dev/null; then
            _glot_info "rama creada desde main / branch created from main: $branch"
        elif git -C "$sub" switch -q -c "$branch" 2>/dev/null; then
            _glot_warn "no hay rama main; la rama nace de ${current:-HEAD} / no main branch; branch created from ${current:-HEAD}"
        else
            _glot_error "no se pudo crear la rama / cannot create branch: $branch"
            return 1
        fi

        if ! git -C "$sub" push -q -u origin "$branch" 2>/dev/null; then
            _glot_error "no se pudo publicar la rama / cannot publish branch: $branch"
            return 1
        fi
        _glot_info "publicada / published: origin/$branch"

        if ! mkdir -p -- "$module_dir"; then
            _glot_error "no se pudo crear el directorio / cannot create directory: $module_dir"
            return 1
        fi
    fi

    # 7. Estado del sprint: si falla, la rama ya estaría preparada y se avisa.
    for pair in "lang=$lang" "phase=$phase" "module=$module" "branch=$branch" "spec=$spec" "repo=$lang" "target=submodule"; do
        if ! _glot_state_rewrite set "${pair%%=*}" "${pair#*=}"; then
            _glot_error "la rama ya está preparada, pero no se pudo guardar el estado / the branch is ready, but the state could not be saved"
            return 3
        fi
    done

    # 8. Dato para stdout: la carpeta de la **fase**, que es donde deja al autor la capa
    # cargable (el módulo que acaba de crearse lo imprime `new`, al bajar a él).
    printf '%s\n' "$phase_dir"
    # El recordatorio del `cd` solo vale para el modo programa: con la capa cargable el
    # `cd` ya lo ha hecho la función, y repetirlo ahí sería contradecirse.
    if [[ -z "${GLOT_LOADED:-}" ]]; then
        _glot_info "recuerda / remember: cd \"\$(glot use $lang $target $kind)\" — o carga la capa con \"glot install\" y el cd lo hace use / or load the layer with \"glot install\" and use does the cd"
        _glot_info "nunca dentro de una tubería: el cd se queda en el subshell / never inside a pipeline: the cd stays in the subshell"
    fi

    return 0
}

# --- instalación y capa cargable (L8) ----------------------------------------

# _glot_home — HOME, con error propio si no está (contexto de cron o systemd). Se usa en
# lugar de `$HOME` directo para no depender de `set -u` ni de un entorno completo.
_glot_home() {
    if [[ -z "${HOME:-}" ]]; then
        _glot_error 'sin HOME: define HOME o usa GLOT_INSTALL_DIR / no HOME: set HOME or use GLOT_INSTALL_DIR'
        return 1
    fi
    printf '%s\n' "$HOME"
}

# _glot_install_dir — dónde vive la **copia estable**: GLOT_INSTALL_DIR > ~/.local/share/glot.
# La copia incluye `glot.sh`, `data/`, `prompts/` y `completions/`, porque el script los
# busca a su lado (`_glot_data_file`, `_glot_prompts_dir`, `_glot_completion_file`).
_glot_install_dir() {
    printf '%s\n' "${GLOT_INSTALL_DIR:-$(_glot_home)/.local/share/glot}"
}

# _glot_install_bin — enlace del PATH: GLOT_INSTALL_BIN > ~/.local/bin/glot.
_glot_install_bin() {
    printf '%s\n' "${GLOT_INSTALL_BIN:-$(_glot_home)/.local/bin/glot}"
}

# _glot_install_completion <shell> — dónde busca cada shell su completado: el directorio de
# bash-completion para bash, y el `fpath` de zsh para zsh.
_glot_install_completion() {
    local shell="$1"

    case "$shell" in
        bash) printf '%s\n' "${BASH_COMPLETION_DIR:-$(_glot_home)/.local/share/bash-completion/completions}/glot" ;;
        zsh) printf '%s\n' "${ZSH_COMPLETION_DIR:-$(_glot_home)/.zsh/completions}/_glot" ;;
        *) return 1 ;;
    esac
}

# _glot_rc_file <shell> — archivo de arranque del shell.
_glot_rc_file() {
    case "$1" in
        bash) printf '%s\n' "$(_glot_home)/.bashrc" ;;
        zsh) printf '%s\n' "$(_glot_home)/.zshrc" ;;
        *) return 1 ;;
    esac
}

# _glot_install_sha <archivo> — huella corta del archivo instalado, para que `doctor`
# detecte una copia vieja. `cksum` es POSIX y ya se usa para el estado.
_glot_install_sha() {
    [[ -r "$1" ]] || return 1
    cksum <"$1" | awk '{printf "%08d", $1}'
}

# _glot_install_files <dir> [script|data] — lo que viaja con la copia, en orden estable:
# el script, los datos, las plantillas y los completados. `script` deja solo el script;
# `data`, todo lo demás; sin grupo, lo pide todo.
_glot_install_files() {
    local dir="$1"
    local group="${2:-all}"
    local item=""

    if [[ "$group" != "data" ]]; then
        printf '%s\n' "$dir/glot.sh"
    fi

    if [[ "$group" != "script" ]]; then
        for item in "$dir"/data/* "$dir"/prompts/* "$dir"/completions/*; do
            [[ -f "$item" ]] || continue
            printf '%s\n' "$item"
        done
    fi
}

# _glot_install_prune <origen> <copia> <subcarpeta> — retira de la copia lo que el clon ya no
# tiene. `cp -R` no borra: sin esto, un fichero retirado del clon se queda en la copia y la
# huella no vuelve a cuadrar nunca (medido el 2026-10-17: `data/canonical_names.tsv` y dos más,
# de una versión anterior, hacían que `doctor` dijera `install_stale: yes` justo después de
# instalar, y el remedio que anunciaba —reinstalar— no lo arreglaba).
_glot_install_prune() {
    local src="$1"
    local dst="$2"
    local sub="$3"
    local rel=""
    local count=0

    [[ -d "$src/$sub" && -d "$dst/$sub" ]] || return 0
    while IFS= read -r -d '' rel; do
        rel="${rel#./}"
        [[ -e "$src/$sub/$rel" ]] && continue
        if rm -f -- "$dst/$sub/$rel" 2>/dev/null; then
            count=$((count + 1))
        fi
    done < <(cd -- "$dst/$sub" && find . -type f -print0 2>/dev/null)
    if ((count > 0)); then
        _glot_info "retirados de la copia / pruned from the copy: $count en / in $sub"
    fi
    return 0
}

# _glot_install_fingerprint <dir> [script|data] — huella de lo instalado. Desde la v1.1.0
# `install` guarda la huella **completa** y no solo la de `glot.sh`: una copia con el
# `data/` o las plantillas viejos deja de pasar por buena (medido el 2026-09-25: la copia
# seguía diciendo `install_stale: no` con el comando de pruebas de Ada anterior).
_glot_install_fingerprint() {
    local dir="$1"
    local group="${2:-all}"
    local files=""
    local item=""

    files="$(_glot_install_files "$dir" "$group" | LC_ALL=C sort)"
    [[ -n "$files" ]] || return 1

    while IFS= read -r item; do
        printf '%s\t%s\n' "${item#"$dir"/}" "$(_glot_install_sha "$item" || printf '%s' '-')"
    done <<<"$files" | cksum | awk '{printf "%08d", $1}'
}

# _glot_install_meta <dir> — metadatos de la instalación: `clave=valor` con la versión, el
# clon del que salió, la fecha y la huella de `glot.sh`. Es lo que permite decir en
# `doctor` si la copia instalada se quedó atrás.
_glot_install_meta() {
    printf '%s/install.meta\n' "$1"
}

# _glot_rc_block <dir> <shell> — el bloque que se escribe en el rc, con las dos marcas que
# hacen que ponerlo y quitarlo sea quirúrgico. En bash carga la copia (define la función);
# en zsh solo añade el directorio del completado, porque la capa cargable es de bash.
_glot_rc_block() {
    local dir="$1"
    local shell="$2"
    local comp=""

    printf '# >>> glot (install) >>>\n'
    case "$shell" in
        bash)
            printf '# capa cargable de glot: define la función y `use` hace el cd real / glot loadable layer\n'
            printf 'if [ -r "%s/glot.sh" ]; then . "%s/glot.sh"; fi\n' "$dir" "$dir"
            ;;
        zsh)
            comp="$(_glot_install_completion zsh)"
            printf '# completado de glot: la capa cargable es de bash / glot completion: the loadable layer is bash only\n'
            printf 'fpath+=("%s")\n' "${comp%/_glot}"
            ;;
    esac
    printf '# <<< glot (install) <<<\n'
}

# _glot_rc_write <rc> <shell> — deja el bloque de ese shell en su rc sin duplicarlo: lo que
# hubiera entre las marcas se sustituye y, si no hay marcas, el bloque se añade al final.
_glot_rc_write() {
    local rc="$1"
    local shell="$2"
    local block=""
    local tmp=""

    block="$(_glot_rc_block "$(_glot_install_dir)" "$shell")"

    if [[ -f "$rc" ]]; then
        tmp="$(mktemp --tmpdir="$(dirname -- "$rc")" .glot-rc.XXXXXX)" || return 1
        if ! awk -v block="$block" '
            $0 == "# >>> glot (install) >>>" { print block; skip = 1; next }
            $0 == "# <<< glot (install) <<<" { skip = 0; next }
            !skip { print }' "$rc" >"$tmp"; then
            rm -f -- "$tmp"
            return 1
        fi
        if ! grep -qF -- '# >>> glot (install) >>>' "$tmp"; then
            printf '\n%s\n' "$block" >>"$tmp" || {
                rm -f -- "$tmp"
                return 1
            }
        fi
        mv -f -- "$tmp" "$rc" || {
            rm -f -- "$tmp"
            return 1
        }
    else
        printf '%s\n' "$block" >"$rc" || return 1
    fi

    return 0
}

# _glot_rc_remove <rc> — quita el bloque, dejando el resto del archivo intacto.
_glot_rc_remove() {
    local rc="$1"
    local tmp=""

    [[ -f "$rc" ]] || return 0
    grep -qF -- '# >>> glot (install) >>>' "$rc" || return 0

    tmp="$(mktemp --tmpdir="$(dirname -- "$rc")" .glot-rc.XXXXXX)" || return 1
    if ! awk '
        $0 == "# >>> glot (install) >>>" { skip = 1; next }
        $0 == "# <<< glot (install) <<<" { skip = 0; next }
        !skip { print }' "$rc" >"$tmp"; then
        rm -f -- "$tmp"
        return 1
    fi
    mv -f -- "$tmp" "$rc" || {
        rm -f -- "$tmp"
        return 1
    }

    return 0
}

# _glot_delegates_hint [cop|agy] — las **dos** líneas de delegado que el autor pega en
# su rc. Las imprime `install` —por stdout en el plan y por stderr al instalar— y también
# `ask` cuando le falta el delegado, que es donde el autor se entera de que hacen falta: la
# orden es **del autor**, así que no se escribe en el rc ni viaja en el repositorio. Con `cop`
# o `agy` imprime solo esa línea, para el caso de que falte una de las dos. Los
# marcadores (`{root}`, `{spec}`, `{module_dir}`, `{model}` y `{effort}`) los resuelve `ask`, de
# modo que tampoco queda ninguna ruta de la máquina; la línea de Copilot los usa para llevar el
# **esfuerzo del perfil** al CLI, que es la única forma de aplicarlo.
_glot_delegates_hint() {
    local only="${1:-}"

    if [[ -z "$only" ]]; then
        printf 'delegados: estas dos líneas van en tu rc / delegates: these two lines go in your rc\n'
    fi
    [[ "$only" == "agy" ]] || printf "export GLOT_DELEGATE_COP='copilot -C {module_dir} -p \"\$(cat)\" --add-dir {root} --allow-all-tools {reasoning_args}'\n"
    [[ "$only" == "cop" ]] || printf "export GLOT_DELEGATE_AGY='agy --model {model} -p \"\$(cat)\" --add-dir {root}'\n"
}

# _glot_cmd_install — copia estable, enlace en el PATH, completados y bloque del rc.
# Idempotente: repetirlo deja lo mismo. Muta: admite `-n`.
# Códigos: 0 instalado · 1 entorno (HOME, fuente, enlace ajeno) · 2 uso · 3 no se pudo escribir.
_glot_cmd_install() {
    local src="$GLOT_SCRIPT_DIR"
    local dir=""
    local bin=""
    local shell=""
    local comp=""
    local rc=""
    local -a shells=()
    local -a files=()

    if [[ $# -gt 0 ]]; then
        _glot_error "uso / usage: glot install"
        _glot_hint
        return 2
    fi

    dir="$(_glot_install_dir)" || return 1
    bin="$(_glot_install_bin)" || return 1

    # Instalar desde la **copia instalada** no es una actualización: se recopia sobre sí
    # misma (`cp: son el mismo fichero`) y no trae nada nuevo. Se dice de dónde hay que
    # lanzarlo, que es el clon: es la trampa que se mide al querer actualizar la copia
    # desde el propio `glot` instalado.
    if [[ "$(readlink -f -- "$src" 2>/dev/null || printf '%s' "$src")" == \
        "$(readlink -f -- "$dir" 2>/dev/null || printf '%s' "$dir")" ]]; then
        _glot_error "esta es la copia instalada, no el clon / this is the installed copy, not the clone"
        _glot_info "lanza install desde el clon / run install from the clone: ./glot/glot.sh install"
        return 1
    fi

    for shell in bash zsh; do
        command -v "$shell" >/dev/null 2>&1 && shells+=("$shell")
    done

    if ((_glot_dry_run)); then
        printf 'mkdir -p %s\n' "$dir"
        printf 'cp %s/glot.sh %s/glot.sh\n' "$src" "$dir"
        for shell in data prompts completions; do
            [[ -d "$src/$shell" ]] && printf 'cp -R %s/%s %s/%s\n' "$src" "$shell" "$dir" "$shell"
        printf '# retirar de la copia lo que el clon ya no trae / prune what the clone no longer has\n'
        done
        printf 'chmod +x %s/glot.sh\n' "$dir"
        printf 'ln -sf %s/glot.sh %s\n' "$dir" "$bin"
        for shell in ${shells[@]+"${shells[@]}"}; do
            comp="$(_glot_install_completion "$shell")"
            printf 'cp %s/completions/glot.%s %s\n' "$src" "$shell" "$comp"
            printf '# bloque en / block in %s\n' "$(_glot_rc_file "$shell")"
        done
        printf '%s\n' "$dir"
        _glot_delegates_hint
        return 0
    fi

    if [[ ! -r "$src/glot.sh" ]]; then
        _glot_error "no se encuentra el script original / cannot find the original script: $src/glot.sh"
        return 1
    fi
    if [[ -e "$bin" && ! -L "$bin" ]]; then
        _glot_error "hay algo que no es un enlace en el PATH / there is a non-symlink in the PATH: $bin"
        _glot_info 'quítalo tú o cambia GLOT_INSTALL_BIN / remove it yourself or set GLOT_INSTALL_BIN'
        return 1
    fi
    if [[ -L "$bin" ]]; then
        local current=""
        current="$(readlink -f -- "$bin" 2>/dev/null || true)"
        if [[ "$current" != "$dir/glot.sh" ]]; then
            _glot_error "el enlace del PATH es de otro / the PATH symlink belongs to something else: $bin"
            _glot_info "→ ${current:-?} · quítalo tú o cambia GLOT_INSTALL_BIN / remove it yourself or set GLOT_INSTALL_BIN"
            return 1
        fi
    fi

    mkdir -p -- "$dir" || {
        _glot_error "no se pudo crear el directorio de instalación / cannot create the install directory: $dir"
        return 3
    }

    files=(glot.sh)
    for shell in data prompts completions; do
        [[ -d "$src/$shell" ]] && files+=("$shell")
    done

    for shell in "${files[@]}"; do
        if ! cp -Rf -- "$src/$shell" "$dir/" 2>/dev/null; then
            _glot_error "no se pudo copiar / cannot copy: $src/$shell"
            return 3
        fi
    done
    for shell in data prompts completions; do
        _glot_install_prune "$src" "$dir" "$shell"
    done
    chmod +x -- "$dir/glot.sh" 2>/dev/null || true
    _glot_info "copia estable / stable copy: $dir"

    # metadatos: con esto `doctor` puede decir si la copia se quedó vieja. La huella `sha`
    # cubre todo lo que viaja con la copia, y `data_sha` deja aislada la parte de datos,
    # plantillas y completados, que es la que se olvida al reinstalar.
    {
        printf 'version=%s\n' "$GLOT_VERSION"
        printf 'source=%s\n' "$src"
        printf 'date=%s\n' "$(date -Iseconds)"
        printf 'sha=%s\n' "$(_glot_install_fingerprint "$dir" || printf '%s' '-')"
        printf 'script_sha=%s\n' "$(_glot_install_fingerprint "$dir" script || printf '%s' '-')"
        printf 'data_sha=%s\n' "$(_glot_install_fingerprint "$dir" data || printf '%s' '-')"
    } >"$(_glot_install_meta "$dir")" || {
        _glot_error 'no se pudieron escribir los metadatos / cannot write the metadata'
        return 3
    }

    mkdir -p -- "$(dirname -- "$bin")" || {
        _glot_error "no se pudo crear la carpeta del enlace / cannot create the symlink directory: $(dirname -- "$bin")"
        return 3
    }
    if ! ln -sfn -- "$dir/glot.sh" "$bin"; then
        _glot_error "no se pudo crear el enlace / cannot create the symlink: $bin"
        return 3
    fi
    _glot_info "enlace / symlink: $bin → $dir/glot.sh"

    for shell in ${shells[@]+"${shells[@]}"}; do
        comp="$(_glot_install_completion "$shell")"
        if [[ -r "$src/completions/glot.$shell" ]]; then
            mkdir -p -- "$(dirname -- "$comp")" || {
                _glot_error "no se pudo crear la carpeta del completado / cannot create the completion directory"
                return 3
            }
            if ! cp -f -- "$src/completions/glot.$shell" "$comp"; then
                _glot_error "no se pudo instalar el completado / cannot install the completion: $comp"
                return 3
            fi
            rm -f -- "$comp.gz" 2>/dev/null || true
            _glot_info "completado / completion: $comp"
        fi

        rc="$(_glot_rc_file "$shell")"
        [[ -e "$rc" ]] || _glot_info "no existía, se crea / did not exist, creating: $rc"
        if ! _glot_rc_write "$rc" "$shell"; then
            _glot_error "no se pudo escribir el bloque en el rc / cannot write the rc block: $rc"
            return 3
        fi
        _glot_info "bloque / block: $rc"
    done

    printf '%s\n' "$dir"
    _glot_info "abre una shell nueva, o recárgala / open a new shell, or reload it: . $(_glot_rc_file bash)"
    _glot_delegates_hint >&2
    return 0
}

# _glot_cmd_uninstall — deshace lo que dejó `install`: quita el bloque de los rc, borra los
# completados, retira el enlace (solo si es el nuestro) y la copia. Idempotente: sin nada
# instalado devuelve 0 y lo dice. Admite `-n`. Códigos: 0 · 1 entorno · 2 uso · 3 no se pudo borrar.
_glot_cmd_uninstall() {
    local dir=""
    local bin=""
    local shell=""
    local comp=""
    local rc=""
    local -a shells=()
    local found=0

    if [[ $# -gt 0 ]]; then
        _glot_error "uso / usage: glot uninstall"
        _glot_hint
        return 2
    fi

    dir="$(_glot_install_dir)" || return 1
    bin="$(_glot_install_bin)" || return 1

    for shell in bash zsh; do
        command -v "$shell" >/dev/null 2>&1 && shells+=("$shell")
    done

    if ((_glot_dry_run)); then
        for shell in ${shells[@]+"${shells[@]}"}; do
            printf '# quitar el bloque de %s\n' "$(_glot_rc_file "$shell")"
            printf 'rm -f %s\n' "$(_glot_install_completion "$shell")"
        done
        printf 'rm -f %s\n' "$bin"
        printf 'rm -rf %s\n' "$dir"
        return 0
    fi

    for shell in ${shells[@]+"${shells[@]}"}; do
        rc="$(_glot_rc_file "$shell")"
        if ! _glot_rc_remove "$rc"; then
            _glot_error "no se pudo limpiar el rc / cannot clean the rc: $rc"
            return 3
        fi
        comp="$(_glot_install_completion "$shell")"
        if [[ -e "$comp" ]]; then
            rm -f -- "$comp" || {
                _glot_error "no se pudo borrar el completado / cannot remove the completion: $comp"
                return 3
            }
            rmdir --ignore-fail-on-non-empty -- "$(dirname -- "$comp")" 2>/dev/null || true
            found=1
        fi
    done

    if [[ -L "$bin" ]]; then
        rm -f -- "$bin" || {
            _glot_error "no se pudo quitar el enlace / cannot remove the symlink: $bin"
            return 3
        }
        found=1
    elif [[ -e "$bin" ]]; then
        _glot_warn "no es un enlace nuestro, se deja / it is not our symlink, leaving it: $bin"
    fi

    if [[ -d "$dir" ]]; then
        rm -rf -- "$dir" || {
            _glot_error "no se pudo borrar la copia / cannot remove the copy: $dir"
            return 3
        }
        found=1
    fi

    if ((found == 0)); then
        _glot_info 'no había nada instalado / nothing was installed'
        printf 'nothing\n'
    else
        _glot_info 'instalación retirada / installation removed'
        printf '%s\n' "$dir"
    fi

    return 0
}

# --- dispatcher --------------------------------------------------------------

# _glot_main — dispatcher: lee los flags globales, resuelve el verbo y lo ejecuta. Se
# llama desde la rama de ejecución (programa), nunca desde la capa cargable, que delega
# en el programa para no divergir en nada.
_glot_main() {
    # Inicializa las variables de estado globales / Initialize global state variables
    local cmd=""

    # Opciones globales: -q / --quiet
    # Procesa las opciones globales antes de despachar el comando
    # Process global options before dispatching the command
    while [[ $# -gt 0 ]]; do
        # Maneja las opciones globales / Handle global options
        case "$1" in
            -q | --quiet)
                # Activa el modo silencioso / Enable quiet mode
                _glot_quiet=1
                # Continúa con el siguiente argumento / Continue with the next argument
                shift
                ;;
            -n | --dry-run)
                # No escribe el estado, solo muestra el plan / Do not write state, just show the plan
                _glot_dry_run=1
                shift
                ;;
            *) break ;;
        esac
    done

    # Despacha el comando / Dispatch the command
    cmd="${1:-}"
    # El primer argumento después de las opciones globales es el comando / The first argument after global options is the command
    if [[ $# -gt 0 ]]; then
        # Elimina el comando de la lista de argumentos / Remove the command from the argument list
        shift
    fi

    # Los flags globales valen en **cualquier** posición: la mano escribe `glot new -n …`
    # y hasta la v1.3.0 solo se entendían delante del verbo (medido el 2026-09-26:
    # `glot new -n ada …` → `opción desconocida: -n`, y `glot save -n 4a …` tomaba `-n`
    # por el paso). Se retiran de los argumentos del verbo, que nunca los usa como dato:
    # los datos son lenguaje, fase/módulo y paso.
    #
    # Global flags are valid **anywhere**: the hand types `glot new -n …` and until v1.3.0
    # they were only understood before the verb (measured on 2026-09-26). They are removed
    # from the verb's arguments, which never use them as data.
    if [[ $# -gt 0 ]]; then
        local -a rest=()
        while [[ $# -gt 0 ]]; do
            case "$1" in
                -q | --quiet)
                    _glot_quiet=1
                    shift
                    ;;
                -n | --dry-run)
                    _glot_dry_run=1
                    shift
                    ;;
                *)
                    rest+=("$1")
                    shift
                    ;;
            esac
        done
        set -- ${rest[@]+"${rest[@]}"}
    fi

    # Despacha el comando según el verbo / Dispatch the command based on the verb
    case "$cmd" in
        "" | help | -h | --help)
            # Muestra la ayuda para el comando dado / Show help for the given command
            _glot_cmd_help "$@"
            ;;
        version | -V | --version)
            # Muestra la versión de la herramienta / Show the tool version
            _glot_cmd_version
            ;;
        doctor)
            # Ejecuta el diagnóstico del entorno / Run environment diagnostics
            _glot_cmd_doctor
            ;;
        greet)
            # Saluda al usuario / Greet the user
            _glot_cmd_greet "$@"
            ;;
        set)
            # Guarda una clave en el estado / Store a state key
            _glot_cmd_set "$@"
            ;;
        get)
            # Lee una clave del estado / Read a state key
            _glot_cmd_get "$@"
            ;;
        unset)
            # Elimina una clave del estado / Remove a state key
            _glot_cmd_unset "$@"
            ;;
        list)
            # Lista el estado / List the state
            _glot_cmd_list
            ;;
        path)
            # Imprime la ruta del archivo de estado / Print the state file path
            _glot_cmd_path
            ;;
        langs)
            # Catálogo de lenguajes / Language catalogue
            _glot_cmd_langs
            ;;
        modules)
            # Catálogo de módulos del roadmap / Roadmap module catalogue
            _glot_cmd_modules "$@"
            ;;
        models)
            # Catálogo de perfiles y modelos / Profile and model catalogue
            _glot_cmd_models "$@"
            ;;
        delegates)
            # Catálogo de alias de modelo por delegado / per-delegate model alias catalogue
            _glot_cmd_delegates "$@"
            ;;
        progress)
            # Estado del roadmap / Roadmap state
            _glot_cmd_progress "$@"
            ;;
        completion)
            # Autocompletado en stdout / Completion script on stdout
            _glot_cmd_completion "$@"
            ;;
        test)
            # Ejecuta la suite del módulo asignado / Runs the assigned module suite
            _glot_cmd_test "$@"
            ;;
        sync-build)
            _glot_cmd_sync_build "$@"
            ;;
        verify)
            # Ejecuta el verificador del lenguaje / Runs the language verifier
            _glot_cmd_verify "$@"
            ;;
        evidence)
            # Deja el acta de la salida real del sprint / writes the sprint record with the real output
            _glot_cmd_evidence "$@"
            ;;
        close)
            # Registra el cierre del módulo en el checklist y el roadmap / records the module closure in the checklist and the roadmap
            _glot_cmd_close "$@"
            ;;
        validate)
            # Pasa el encargo `validate` al validador automático / hands the `validate` request to the automatic validator
            _glot_cmd_validate "$@"
            ;;
        prompt)
            # Arma el encargo del sprint / Builds the sprint request
            _glot_cmd_prompt "$@"
            ;;
        ask)
            # Envía el encargo al delegado / Sends the request to the delegate
            _glot_cmd_ask "$@"
            ;;
        use)
            # Sitúa el trabajo del sprint / Locates the sprint work
            _glot_cmd_use "$@"
            ;;
        new)
            # Inicializa el lenguaje y crea el esqueleto / initialises the language and creates the skeleton
            _glot_cmd_new "$@"
            ;;
        scaffold)
            # Completa el esqueleto que deja `new` / Completes the skeleton `new` leaves behind
            _glot_cmd_scaffold "$@"
            ;;
        save)
            # Confirma con la convención del repositorio / commits with the repository convention
            _glot_cmd_save "$@"
            ;;
        status)
            # Informa de submódulos, ramas y punteros, sin tocar nada / reports submodules, branches and pointers, touching nothing
            _glot_cmd_status "$@"
            ;;
        artifacts)
            _glot_cmd_artifacts "$@"
            ;;
        integrate)
            _glot_cmd_integrate "$@"
            ;;
        pointer)
            # Prepara el puntero del submódulo para confirmarlo / prepares the submodule pointer to be committed
            _glot_cmd_pointer "$@"
            ;;
        finish)
            # Puntero y cierre del monorepo en un paso / submodule pointer and monorepo closure in one step
            _glot_cmd_finish "$@"
            ;;
        clean)
            # Borra los artefactos del módulo y sincroniza el submódulo / removes the module artefacts and syncs the submodule
            _glot_cmd_clean "$@"
            ;;
        install)
            # Copia estable, enlace, completados y bloque del rc / stable copy, symlink, completions and the rc block
            _glot_cmd_install "$@"
            ;;
        uninstall)
            # Deshace lo que dejó install / undoes what install left behind
            _glot_cmd_uninstall "$@"
            ;;
        -*)
            # Maneja las opciones desconocidas / Handle unknown options
            _glot_error "opción desconocida / unknown option: $cmd"
            _glot_hint
            return 2
            ;;
        *)
            # Maneja los verbos desconocidos / Handle unknown verbs. Si el nombre es un
            # encargo registrado, se sugiere el verbo que lo arma (`glot suite` →
            # `glot prompt suite`): los encargos son la mitad del ciclo y no se descubren
            # solos.
            _glot_error "verbo desconocido / unknown verb: $cmd"
            if _glot_prompt_registered "$cmd"; then
                printf 'glot: quizá buscabas / maybe you meant: glot prompt %s\n' "$cmd" >&2
            else
                _glot_hint
            fi
            return 2
            ;;
    esac
}

# Un solo archivo, dos modos (regla 15 del contrato):
#   - **programa**: `./glot/glot.sh <verbo>` fija las opciones del shell en este
#     proceso y ejecuta el dispatcher;
#   - **cargado**: `source glot.sh` define la función `glot` y **no ejecuta nada**. Esa
#     función delega en el programa —mismas opciones, mismo comportamiento, cero
#     divergencia— y la única diferencia son los `cd` reales, que solo puede hacer una
#     función en la shell actual: el ciclo **te lleva donde toca** (v1.6.2) —`use` a la
#     carpeta de la fase, `new` a la del módulo y `save 7`/`8` a la raíz del lenguaje—.
#     En ensayo (`-n`) no hay `cd`: la salida es un plan.
if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
    set -euo pipefail
    _glot_main "$@"
else
    _GLOT_SELF="${BASH_SOURCE[0]}"
    glot() {
        local arg=""
        local verb=""
        local dry=0
        local handover=0
        local path=""
        local lang=""
        local root=""
        local sub=""
        local rc=0

        for arg in "$@"; do
            case "$arg" in
                -n | --dry-run) dry=1 ;;
            esac
            if [[ -z "$verb" && "$arg" != -* ]]; then
                verb="$arg"
            fi
        done

        # Confirmar el 7 o el 8 entrega el sprint a la integración, y eso se hace desde la
        # raíz del lenguaje: la carpeta del módulo no existe en el `main` del submódulo, así
        # que quedarse ahí deja un directorio sin contenido al hacer `switch`. El paso se
        # reconoce por su ordinal o por su alias.
        if [[ "$verb" == "save" && "$dry" -eq 0 ]]; then
            for arg in "$@"; do
                case "$arg" in
                    7 | 8 | docs-module | docs-language) handover=1 ;;
                esac
            done
        fi

        # `use`, `new` y `scaffold` imprimen la carpeta donde dejan al autor —la fase, y el
        # módulo, que es la misma en los dos últimos—, así que aquí el `cd` es el del dato:
        # `scaffold` se lanza a menudo desde la raíz del monorepo y sin esto el autor se
        # queda fuera. En modo programa no hay `cd`: el recordatorio del propio verbo dice
        # cómo hacerlo.
        if [[ ("$verb" == "use" || "$verb" == "new" || "$verb" == "scaffold") && "$dry" -eq 0 ]]; then
            path="$(GLOT_LOADED=1 "$BASH" "$_GLOT_SELF" "$@")" || rc=$?
            ((rc == 0)) || return "$rc"
            if [[ -n "$path" && -d "$path" ]]; then
                cd -- "$path" || return $?
            fi
            printf '%s\n' "$path"
            return 0
        fi

        if [[ "$handover" -eq 1 ]]; then
            GLOT_LOADED=1 "$BASH" "$_GLOT_SELF" "$@" || rc=$?
            ((rc == 0)) || return "$rc"
            # La raíz del lenguaje es el árbol de trabajo del submódulo en el que está el
            # autor —ahí vive la sesión del sprint—, y si el verbo se lanza desde la raíz
            # del monorepo, la del lenguaje del sprint: así el `cd` no depende de si el
            # lenguaje llegó por argumento o por estado.
            lang="$(_glot_state_get lang 2>/dev/null || true)"
            root="$(_glot_repo_root 2>/dev/null || true)"
            sub="$(git rev-parse --show-toplevel 2>/dev/null || true)"
            [[ -n "$root" && "$sub" == "$root" ]] && sub="$root/$lang"
            if [[ -n "$sub" && -d "$sub" ]]; then
                cd -- "$sub" || return $?
            fi
            return 0
        fi

        GLOT_LOADED=1 "$BASH" "$_GLOT_SELF" "$@"
    }
fi
