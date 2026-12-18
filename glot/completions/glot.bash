# Autocompletado de glot para bash / glot completion for bash.
#
# Se instala con `glot install` (v1.0.0). Hasta entonces / Until then:
#   source <(./glot/glot.sh completion bash)
#
# Los lenguajes, las fases y los módulos se completan en vivo preguntando al
# catálogo (`glot langs`, `glot modules`), así que no hay listas que mantener.
# Si `glot` no está en el PATH, exporta GLOT_CMD con la ruta del script.

_glot_complete() {
    local cur="${COMP_WORDS[COMP_CWORD]}"
    local cmd="${COMP_WORDS[1]}"
    local glot="${GLOT_CMD:-glot}"
    local words=""
    local keys="lang phase module branch spec repo target cause antigravity-model copilot-model open-router-model"
    local verbs="version help doctor greet langs modules models delegates progress completion use new scaffold save test sync-build verify evidence close validate prompt ask status artifacts integrate pointer finish clean install uninstall set get unset list path"
    local i=""
    local positional=0
    local route=copilot

    if ((COMP_CWORD == 1)); then
        COMPREPLY=($(compgen -W "$verbs -q --quiet -n --dry-run -h --help --version" -- "$cur"))
        return 0
    fi

    case "$cmd" in
        help)
            words="$verbs"
            ;;
        use | new)
            if ((COMP_CWORD == 2)); then
                words="$("$glot" langs 2>/dev/null | cut -f1)"
            else
                words="$("$glot" modules 2>/dev/null | cut -f2,3 | tr '\t' '/')"
            fi
            ;;
        modules | progress)
            words="$("$glot" modules 2>/dev/null | cut -f2 | LC_ALL=C sort -u)"
            ;;
        sync-build)
            if ((COMP_CWORD == 2)); then
                words="library test"
            elif ((COMP_CWORD == 4)); then
                words="haskell"
            elif ((COMP_CWORD >= 5)); then
                words="$("$glot" modules 2>/dev/null | cut -f2,3 | tr '\t' '/')"
            fi
            ;;
        test | verify | evidence | close | finish | scaffold | integrate)
            if ((COMP_CWORD == 2)); then
                words="$("$glot" langs 2>/dev/null | cut -f1)"
            else
                words="$("$glot" modules 2>/dev/null | cut -f2,3 | tr '\t' '/')"
            fi
            ;;
        artifacts)
            words="$("$glot" langs 2>/dev/null | cut -f1)"
            ;;
        delegates)
            words="agy copilot open-router"
            ;;
        save)
            if ((COMP_CWORD == 2)); then
                words="$({ "$glot" save || true; } 2>/dev/null | cut -f1,2 | tr '\t' '\n')"
            elif ((COMP_CWORD == 3)); then
                words="$("$glot" langs 2>/dev/null | cut -f1)"
            else
                words="$("$glot" modules 2>/dev/null | cut -f2,3 | tr '\t' '/')"
            fi
            ;;
        prompt)
            if ((COMP_CWORD == 2)); then
                words="$("$glot" prompt 2>/dev/null | cut -f1 | grep -v -e '^$')"
            elif ((COMP_CWORD == 3)); then
                words="$("$glot" langs 2>/dev/null | cut -f1)"
            else
                words="$("$glot" modules 2>/dev/null | cut -f2,3 | tr '\t' '/')"
            fi
            ;;
        ask | validate)
            # `ask` añade el delegado (v1.4.2): la opción y sus dos valores se completan, y el
            # posicional se cuenta **saltando** el valor de `--delegate`, para que el encargo
            # siga completándose aunque la opción vaya delante.
            if [[ "$cur" == --delegate=* ]]; then
                COMPREPLY=($(compgen -W "--delegate=copilot --delegate=antigravity --delegate=open-router" -- "$cur"))
                return 0
            fi
            if [[ "${COMP_WORDS[COMP_CWORD - 1]}" == "--delegate" ]]; then
                COMPREPLY=($(compgen -W "copilot antigravity open-router" -- "$cur"))
                return 0
            fi
            if [[ "${COMP_WORDS[COMP_CWORD - 1]}" == "--effort" ]]; then
                COMPREPLY=($(compgen -W "low medium high" -- "$cur"))
                return 0
            fi
            if [[ "${COMP_WORDS[COMP_CWORD - 1]}" == "--model" ]]; then
                for ((i = 2; i < COMP_CWORD; i++)); do
                    case "${COMP_WORDS[i]}" in
                        --delegate=*) route="${COMP_WORDS[i]#*=}" ;;
                        --delegate) route="${COMP_WORDS[i + 1]}" ;;
                    esac
                done
                [[ "$route" == cop ]] && route=copilot
                words="$("$glot" delegates "$route" 2>/dev/null | cut -f2)"
                COMPREPLY=($(compgen -W "$words" -- "$cur"))
                return 0
            fi
            for ((i = 2; i < COMP_CWORD; i++)); do
                if [[ "${COMP_WORDS[i]}" != -* && "${COMP_WORDS[i - 1]}" != "--delegate" && "${COMP_WORDS[i - 1]}" != "--model" && "${COMP_WORDS[i - 1]}" != "--effort" ]]; then
                    positional=$((positional + 1))
                fi
            done
            [[ "$cmd" == validate ]] && positional=$((positional + 1))
            case "$positional" in
                0) words="$("$glot" prompt 2>/dev/null | cut -f1 | grep -v -e '^$') --delegate --model --effort" ;;
                1) words="$("$glot" langs 2>/dev/null | cut -f1) --delegate --model --effort" ;;
                *) words="$("$glot" modules 2>/dev/null | cut -f2,3 | tr '\t' '/')" ;;
            esac
            ;;
        completion)
            words="bash zsh"
            ;;
        set)
            if ((COMP_CWORD == 2)); then
                words="$keys"
            elif [[ "${COMP_WORDS[COMP_CWORD - 1]}" == "antigravity-model" ]]; then
                # Cada clave de modelo toma un **alias** de `glot delegates` (en vivo),
                # como los lenguajes salen de `langs`.
                words="$("$glot" delegates agy 2>/dev/null | cut -f2)"
            elif [[ "${COMP_WORDS[COMP_CWORD - 1]}" == "copilot-model" ]]; then
                words="$("$glot" delegates copilot 2>/dev/null | cut -f2)"
            elif [[ "${COMP_WORDS[COMP_CWORD - 1]}" == "open-router-model" ]]; then
                words="$("$glot" delegates open-router 2>/dev/null | cut -f2)"
            fi
            ;;
        get | unset)
            words="$keys"
            ;;
    esac

    COMPREPLY=($(compgen -W "$words" -- "$cur"))
    return 0
}

complete -F _glot_complete glot
