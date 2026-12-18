# Autocompletado de glot para zsh / glot completion for zsh.
#
# Se instala con `glot install` (v1.0.0). Hasta entonces / Until then:
#   source <(./glot/glot.sh completion zsh)     # requiere compinit cargado
#
# Los lenguajes, las fases y los módulos se completan en vivo preguntando al
# catálogo (`glot langs`, `glot modules`), así que no hay listas que mantener.
# Si `glot` no está en el PATH, exporta GLOT_CMD con la ruta del script.

_glot_zsh() {
    local glot="${GLOT_CMD:-glot}"
    local -a verbs fases modulos lenguajes encargos pasos
    local i=""
    local positional=0
    local route=copilot

    verbs=(
        'version:versión instalada'
        'help:ayuda general o de un verbo'
        'doctor:diagnóstico del entorno y del repositorio'
        'langs:catálogo de lenguajes y su comando de pruebas'
        'modules:catálogo de módulos del roadmap'
        'models:catálogo de perfiles y modelos'
        'delegates:catálogo de alias de modelo por delegado'
        'progress:estado del roadmap'
        'completion:imprime el autocompletado'
        'use:sitúa el trabajo del sprint'
        'new:inicializa el lenguaje y crea el esqueleto'
        'scaffold:completa la estructura idiomática del módulo'
        'save:confirma con la convención del repositorio'
        'test:ejecuta la suite del módulo asignado'
        'sync-build:declara un módulo Haskell en un target reconocido'
        'verify:ejecuta el verificador del lenguaje'
        'evidence:deja el acta del sprint con la salida real'
        'close:cierra el módulo: checklist y roadmap'
        'validate:valida el módulo con el validador automático'
        'prompt:arma el encargo del sprint'
        'ask:envía el encargo al delegado'
        'status:submódulos, ramas y punteros'
        'artifacts:archivos versionados que coinciden con ignore'
        'integrate:integra localmente la rama del sprint en main'
        'pointer:prepara el puntero del submódulo'
        'finish:cierre del monorepo: puntero + registro'
        'clean:borra artefactos del módulo y sincroniza'
        'install:copia estable, enlace, completado y bloque del rc'
        'uninstall:deshace lo que dejó install'
        'set:guarda una clave del estado'
        'get:lee una clave del estado'
        'unset:borra una clave del estado'
        'list:lista el estado'
        'path:ruta del archivo de estado'
    )

    if ((CURRENT == 2)); then
        _describe 'verbo' verbs
        return 0
    fi

    case "${words[2]}" in
        modules | progress)
            fases=(${(f)"$("$glot" modules 2>/dev/null | cut -f2 | LC_ALL=C sort -u)"})
            _describe 'fase' fases
            ;;
        use | new)
            if ((CURRENT == 3)); then
                lenguajes=(${(f)"$("$glot" langs 2>/dev/null | cut -f1)"})
                _describe 'lenguaje' lenguajes
            else
                modulos=(${(f)"$("$glot" modules 2>/dev/null | cut -f2,3 | tr '\t' '/')"})
                _describe 'módulo' modulos
            fi
            ;;
        save)
            if ((CURRENT == 3)); then
                pasos=(${(f)"$({ "$glot" save || true; } 2>/dev/null | cut -f1,2 | tr '\t' '\n')"})
                _describe 'paso' pasos
            elif ((CURRENT == 4)); then
                lenguajes=(${(f)"$("$glot" langs 2>/dev/null | cut -f1)"})
                _describe 'lenguaje' lenguajes
            else
                modulos=(${(f)"$("$glot" modules 2>/dev/null | cut -f2,3 | tr '\t' '/')"})
                _describe 'módulo' modulos
            fi
            ;;
        sync-build)
            if ((CURRENT == 3)); then
                _values 'target' library test
            elif ((CURRENT == 5)); then
                _values 'lenguaje' haskell
            elif ((CURRENT >= 6)); then
                modulos=(${(f)"$("$glot" modules 2>/dev/null | cut -f2,3 | tr '\t' '/')"})
                _describe 'módulo' modulos
            fi
            ;;
        test | verify | evidence | close | finish | scaffold | integrate)
            if ((CURRENT == 3)); then
                lenguajes=(${(f)"$("$glot" langs 2>/dev/null | cut -f1)"})
                _describe 'lenguaje' lenguajes
            else
                modulos=(${(f)"$("$glot" modules 2>/dev/null | cut -f2,3 | tr '\t' '/')"})
                _describe 'módulo' modulos
            fi
            ;;
        artifacts)
            lenguajes=(${(f)"$("$glot" langs 2>/dev/null | cut -f1)"})
            _describe 'lenguaje' lenguajes
            ;;
        delegates)
            _values 'delegado' agy copilot open-router
            ;;
        prompt)
            if ((CURRENT == 3)); then
                encargos=(${(f)"$("$glot" prompt 2>/dev/null | cut -f1)"})
                _describe 'encargo' encargos
            elif ((CURRENT == 4)); then
                lenguajes=(${(f)"$("$glot" langs 2>/dev/null | cut -f1)"})
                _describe 'lenguaje' lenguajes
            else
                modulos=(${(f)"$("$glot" modules 2>/dev/null | cut -f2,3 | tr '\t' '/')"})
                _describe 'módulo' modulos
            fi
            ;;
        ask | validate)
            # `ask` añade el delegado (v1.4.2): la opción y sus dos valores se completan, y el
            # posicional se cuenta **saltando** el valor de `--delegate`.
            if [[ "${words[CURRENT]}" == --delegate=* ]]; then
                compadd -- --delegate=copilot --delegate=antigravity --delegate=open-router
                return 0
            fi
            if [[ "${words[CURRENT - 1]}" == "--delegate" ]]; then
                compadd -- copilot antigravity open-router
                return 0
            fi
            if [[ "${words[CURRENT - 1]}" == "--effort" ]]; then
                compadd -- low medium high
                return 0
            fi
            if [[ "${words[CURRENT - 1]}" == "--model" ]]; then
                for ((i = 3; i < CURRENT; i++)); do
                    case "${words[i]}" in
                        --delegate=*) route="${words[i]#*=}" ;;
                        --delegate) route="${words[i + 1]}" ;;
                    esac
                done
                [[ "$route" == cop ]] && route=copilot
                encargos=(${(f)"$("$glot" delegates "$route" 2>/dev/null | cut -f2)"})
                compadd -- "${encargos[@]}"
                return 0
            fi
            for ((i = 3; i < CURRENT; i++)); do
                if [[ "${words[i]}" != -* && "${words[i - 1]}" != "--delegate" && "${words[i - 1]}" != "--model" && "${words[i - 1]}" != "--effort" ]]; then
                    positional=$((positional + 1))
                fi
            done
            [[ "${words[2]}" == validate ]] && positional=$((positional + 1))
            case "$positional" in
                0)
                    encargos=(${(f)"$("$glot" prompt 2>/dev/null | cut -f1)"})
                    encargos+=(--delegate --model --effort)
                    _describe 'encargo' encargos
                    ;;
                1)
                    lenguajes=(${(f)"$("$glot" langs 2>/dev/null | cut -f1)"})
                    _describe 'lenguaje' lenguajes
                    ;;
                *)
                    modulos=(${(f)"$("$glot" modules 2>/dev/null | cut -f2,3 | tr '\t' '/')"})
                    _describe 'módulo' modulos
                    ;;
            esac
            ;;
        completion)
            _values 'shell' bash zsh
            ;;
        get | unset)
            _values 'clave' lang phase module branch spec repo target cause antigravity-model copilot-model open-router-model
            ;;
        set)
            if [[ "${words[CURRENT - 1]}" == "antigravity-model" ]]; then
                # Cada clave de modelo toma un **alias** de `glot delegates` (en vivo),
                # como los lenguajes salen de `langs`.
                ids=(${(f)"$("$glot" delegates agy 2>/dev/null | cut -f2)"})
                _describe 'alias de AGY' ids
            elif [[ "${words[CURRENT - 1]}" == "copilot-model" ]]; then
                ids=(${(f)"$("$glot" delegates copilot 2>/dev/null | cut -f2)"})
                _describe 'alias de Copilot' ids
            elif [[ "${words[CURRENT - 1]}" == "open-router-model" ]]; then
                ids=(${(f)"$("$glot" delegates open-router 2>/dev/null | cut -f2)"})
                _describe 'alias de OpenRouter' ids
            else
                _values 'clave' lang phase module branch spec repo target cause antigravity-model copilot-model open-router-model
            fi
            ;;
    esac

    return 0
}

compdef _glot_zsh glot
