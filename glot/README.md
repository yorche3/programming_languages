# 🛠️ glot — CLI del monorepo / monorepo CLI

**ES:** `glot` convierte el ciclo de trabajo de un módulo —**situar, crear, ejecutar, delegar, cerrar y publicar**— en comandos reproducibles, y deja la evidencia en el repositorio. Es **tooling del monorepo**: no es un módulo del roadmap, no altera `.gitmodules` ni los contadores `X/50` de [`docs/ROADMAP.md`](../docs/ROADMAP.md).

**EN:** `glot` turns the per-module work cycle —**locate, create, run, delegate, close and publish**— into reproducible commands, and leaves the evidence in the repository. It is **monorepo tooling**: it is not a roadmap module, it touches neither `.gitmodules` nor the `X/50` counters in [`docs/ROADMAP.md`](../docs/ROADMAP.md).

Versión en desarrollo / Development version: **v2.2.0-dev** en [`glot.sh`](glot.sh).
Última versión cerrada / Last closed version: **v2.1.0** en
[`versions/glot_2.1.0.sh`](versions/glot_2.1.0.sh); límites de verificación /
verification limitations: [`docs/VERSIONS.md`](docs/VERSIONS.md).

**ES:** `new` retira el `.git/` creado durante la inicialización
de un módulo vacío solo si sus metadatos pasan las comprobaciones de seguridad.
Un Git anidado preexistente se conserva y bloquea `new`/`scaffold` con un
diagnóstico: revísalo antes de decidir qué hacer. Desde el Git anidado, glot
detecta el superproyecto del submódulo para consultar el mismo estado.

**EN:** `new` removes a module-local `.git/` created during
initialization of an empty module only after safety checks. Pre-existing
nested Git is preserved and blocks `new`/`scaffold` with a diagnostic; inspect
it before deciding what to do. State lookup still resolves the submodule's
superproject from inside nested Git.

Configuración vigente de las tres rutas y BYOK / Current three-route and BYOK
configuration: [`docs/VALIDATION.md`](docs/VALIDATION.md).

**ES:** Para un helper interno Haskell ya creado, `glot sync-build library
Nombre.Modulo` o `glot sync-build test Nombre.Modulo` actualiza el target de
la plantilla Cabal reconocida; `-n` muestra el cambio. Manifiestos propios,
exports y conexión del runner requieren revisión.

**EN:** For an existing internal Haskell helper, `glot sync-build library
Module.Name` or `glot sync-build test Module.Name` updates the recognized Cabal
target; `-n` previews it. Custom manifests, exports and runner connection require
review.

---

## 🎯 Objetivo y límites / Goal and boundaries

| Responsabilidad / Responsibility | Detalle / Detail |
|---|---|
| Resolver catálogo y estado | Lenguaje, fase, módulo, rama y especificación del trabajo en curso |
| Preparar el entorno | Directorio del módulo, rama de trabajo y, desde L9, la toolchain esperada |
| Ejecutar y verificar | Comandos nativos del lenguaje desde cualquier directorio, leyendo el estado |
| Crear el esqueleto | `new` inicializa; `scaffold` prepara los archivos repetibles, garantiza `.gitignore` y avisa si queda análisis idiomático delegado |
| Preparar los encargos de IA | Arma el encargo para el agente con las plantillas versionadas de [`prompts/`](prompts/); no lo ejecuta por su cuenta |
| Registrar la evidencia | Salidas reales, checklist de cierre, roadmap y puntero del submódulo |

**No-objetivos / Non-goals:** no es un módulo del roadmap ni toca `.gitmodules` o los contadores; no escribe documentación (la encarga y la valida); no sustituye al agente de VS Code; no publica nada que no se le pida explícitamente; no instala toolchains antes de L9; no es un gestor de proyectos.

El detalle de cada capa y el orden de las versiones están en [`docs/ROADMAP.md`](docs/ROADMAP.md).

---

## 🧪 Verificación aislada / Isolated verification

```bash
bash glot/tests/isolated_test.sh
```

**ES:** Ejecuta un subconjunto con HOME, estado, datos y repositorios Git
temporales. No ejecuta `use` ni `ask`, no usa delegados ni red y no toca los
submódulos reales. Informa los grupos omitidos; **no sustituye** el harness
histórico completo. El ciclo sintético de PHP comprueba `new`, `scaffold`,
evidencia y cierre con ejecutables simulados, no con la toolchain real;
`pointer` y `finish` se prueban con remotos Git locales temporales, incluida
la reanudación después de una evidencia en rojo. `integrate` se comprueba con
upstream y remoto locales, interceptando cualquier intento de push. Los casos del runner C++
usan una salida de Bazel simulada. La instalación temporal se repite, genera
un encargo sin acceder a su árbol de origen y se desinstala. Con Git y un
generador sintéticos se comprueba la limpieza segura de Git anidado y la
conservación de metadatos propios. El scaffold de Ballerina se comprueba con
archivos sintéticos; su runner se comprueba con informes y un ejecutable
simulados, sin invocar su toolchain. Los planes de `validate` comprueban las
rutas Copilot y OpenRouter sin ejecutar el validador.
`--self-test-failure` comprueba que una aserción fallida devuelve un código
distinto de cero.

**EN:** Runs a subset using temporary HOME, state, data and Git repositories.
It does not execute `use` or `ask`, invoke delegates, use the network or touch
real submodules. It reports skipped groups and **does not replace** the full
historical harness. The synthetic PHP cycle checks `new`, `scaffold`, evidence
and closure with stub executables, not the real toolchain; `pointer` and
`finish` use temporary local Git remotes, including recovery after red
evidence. `integrate` is checked with a local upstream and remote while any
push attempt is intercepted. The C++ runner cases use stubbed Bazel output. `--self-test-failure`
checks that a failed assertion returns a nonzero exit code. Temporary installation
is repeated, generates a prompt without its source tree, and is uninstalled.
Synthetic Git repositories and a stub generator also check safe nested-Git
cleanup and preservation of authored metadata. Ballerina scaffold is checked
with synthetic files and its runner with stubbed reports and executable,
without invoking its toolchain. `validate` plans check Copilot and OpenRouter
routing without running a validator.

---

## 🚀 Empezar / Quick start

```bash
cd "$REPO"                              # ruta de tu clon / path to your clone
./glot/glot.sh version
./glot/glot.sh doctor
./glot/glot.sh langs
./glot/glot.sh modules
./glot/glot.sh models                         # perfiles: modelo, esfuerzo, créditos y el de AGY
./glot/glot.sh delegates                      # rutas: agy, copilot, open-router
./glot/glot.sh progress
./glot/glot.sh test php algorithms/naive_sort    # suite del módulo / module suite
./glot/glot.sh verify php algorithms/naive_sort  # sintaxis/lint del lenguaje
./glot/glot.sh evidence php algorithms/naive_sort  # acta con la salida real
./glot/glot.sh -n close php algorithms/naive_sort   # cierre: diff exacto del roadmap
./glot/glot.sh validate php algorithms/naive_sort    # validador automático (opcional; usa el perfil `economy`)
./glot/glot.sh -n new php algorithms/naive_sort   # esqueleto: plan sin tocar nada
./glot/glot.sh new php algorithms/naive_sort      # inicializador del lenguaje
./glot/glot.sh scaffold php algorithms/naive_sort # base repetible; delega solo el análisis pendiente
./glot/glot.sh prompt suite                        # encargo de la suite (paso 4c)
./glot/glot.sh prompt contract_stub                # encargo del contrato y sus esqueletos (paso 4b)
./glot/glot.sh prompt                              # registro: nombre, paso, perfil y descripción
./glot/glot.sh status                              # submódulos, ramas y punteros (solo lectura)
./glot/glot.sh artifacts php                        # candidatos versionados ignorados; solo lectura
./glot/glot.sh -n integrate php algorithms/naive_sort # plan de integración local; sin push
./glot/glot.sh -n pointer php algorithms/naive_sort  # puntero del submódulo: plan sin tocar nada
./glot/glot.sh -n finish php algorithms/naive_sort   # cierre del monorepo: puntero + registro (y al final limpia el estado del sprint)
./glot/glot.sh -n clean php algorithms/naive_sort    # artefactos del módulo: plan sin borrar
./glot/glot.sh set lang php && ./glot/glot.sh get lang
./glot/glot.sh -n install                  # copia estable + rc + completado: plan
./glot/glot.sh install                     # y de verdad, una sola vez
source <(./glot/glot.sh completion bash)   # completado sin instalar nada
```

---

## 📚 Documentación / Documentation

| Documento | Contenido |
|-----------|-----------|
| [`prompts/Delegation_Policy.md`](prompts/Delegation_Policy.md) | Política compartida / Shared policy: bases por prioridad, agrupación por tema e idioma del lenguaje |
| [`docs/ROADMAP.md`](docs/ROADMAP.md) | Capas L0–L9, versiones, criterios de orden y decisiones cerradas |
| [`docs/SPRINT.md`](docs/SPRINT.md) | El ciclo de módulo: 9 pasos, comandos, evidencias y encargos de IA |
| [`docs/CONTRACT.md`](docs/CONTRACT.md) | Contrato de todos los verbos, códigos de salida, almacén de estado y especificación de `use` |
| [`docs/INTERNALS.md`](docs/INTERNALS.md) | Cómo funciona el script por dentro |
| [`docs/VERSIONS.md`](docs/VERSIONS.md) | Log de versiones, archivado, requisitos y cómo verificar |
| [`docs/VALIDATION.md`](docs/VALIDATION.md) | Validador automático con GitHub Copilot CLI |
| [`../docs/WORKFLOW.md`](../docs/WORKFLOW.md) | Ciclo de trabajo del módulo: **norma del monorepo** (todos los lenguajes) |

---

## 📁 Estructura / Structure

```text
glot/
├── README.md                 # Este archivo: qué es glot y mapa de la documentación
├── glot.sh                  # Versión en desarrollo / development version (v2.2.0-dev)
├── completions/              # Autocompletado por shell (se imprime, o lo deja `install`)
│   ├── glot.bash
│   └── glot.zsh
├── prompts/                  # Plantillas de encargo, versionadas
│   ├── Delegation_Policy.md      # Bases y agrupación compartidas; no es un encargo
│   ├── scaffold.prompt.md        # Paso 4a · esqueleto
│   ├── contract_stub.prompt.md   # Paso 4b · contrato y esqueletos del módulo
│   ├── suite.prompt.md           # Paso 4c · suite de pruebas
│   ├── build.prompt.md           # Paso 4d · construcción y enlace de la suite
│   ├── correct.prompt.md         # Paso 4e · corrección de un artefacto anterior al 5
│   ├── implement.prompt.md       # Paso 5 · implementación
│   ├── fix.prompt.md             # Paso 5b · defecto de comportamiento del paso 5
│   ├── refactor.prompt.md        # Paso 5c · reelaboración sin cambio de comportamiento
│   ├── validate.prompt.md        # Paso 6 · informe del validador
│   ├── docs-module.prompt.md     # Paso 7 · README del módulo (Nivel 3)
│   └── docs-language.prompt.md   # Paso 8 · índices del lenguaje (Niveles 1 y 2)
├── data/                     # Catálogo de datos del tooling
│   ├── README.md
│   ├── languages.tsv         # Un lenguaje por fila: init, manifiestos, pruebas, verificador e inicialización
│   ├── init_sequences.tsv    # Secuencia de inicialización por paso: directorio, modo, comando y completado
│   ├── scaffold_templates/   # Plantillas de Makefile que scaffold copia si falta el destino
│   ├── commits.tsv           # Un paso de sprint por fila: alias, ámbito y mensaje de commit
│   ├── display.tsv           # Nombre de presentación por lenguaje, en el orden de las listas del roadmap
│   ├── models.tsv            # Perfil de modelo por fila: modelo, esfuerzo, tope de créditos y encargos
│   ├── delegates.tsv         # Alias de modelo por delegado (agy, copilot), de más barato a más caro
│   └── toolchains.tsv        # Serie verificada por lenguaje: comando que imprime su versión
├── docs/                     # Documentación del tooling
│   ├── ROADMAP.md
│   ├── SPRINT.md
│   ├── CONTRACT.md
│   ├── INTERNALS.md
│   ├── VALIDATION.md
│   └── VERSIONS.md
├── tests/
│   ├── glot_test.sh          # Harness histórico completo
│   └── isolated_test.sh      # Subconjunto aislado, sin use ni ask
└── versions/                 # Snapshots de versiones cerradas
    ├── glot_0.1.0.sh
    ├── glot_0.2.0.sh
    ├── glot_0.3.0.sh
    ├── glot_0.4.0.sh
    ├── glot_0.5.0.sh
    ├── glot_0.6.0.sh
    ├── glot_0.7.0.sh
    ├── glot_0.8.0.sh
    ├── glot_0.9.0.sh
    ├── glot_0.10.0.sh
    ├── glot_0.11.0.sh
    ├── glot_0.12.0.sh
    ├── glot_1.0.0.sh
    ├── glot_1.1.0.sh
    ├── glot_1.2.0.sh
    ├── glot_1.3.0.sh
    ├── glot_1.4.0.sh
    ├── glot_1.4.1.sh
    ├── glot_1.4.2.sh
    ├── glot_1.5.0.sh
    ├── glot_1.6.0.sh
    ├── glot_1.6.1.sh
    ├── glot_1.6.2.sh
    ├── glot_1.7.0.sh
    └── glot_1.7.1.sh
```

---

## ⚙️ Seteo en `.bashrc` / Shell setup

**ES:** Desde la v1.0.0 el archivo es **un solo archivo con dos modos**: ejecutado, se comporta como un programa (usa `set -euo pipefail` sin miedo, porque no se carga); cargado con `source`, define la función `glot` y no ejecuta nada. Cargarlo a mano sigue siendo posible, pero **lo normal es `install`**, que deja la copia estable, el bloque del rc entre marcas y el completado:

**EN:** Since v1.0.0 the file is **one file with two modes**: executed, it behaves like a program (it can use `set -euo pipefail` because it is not sourced); sourced, it defines the `glot` function and runs nothing. Sourcing it by hand still works, but **the normal path is `install`**, which leaves the stable copy, the rc block between markers and the completion:

```bash
./glot/glot.sh -n install   # plan, sin escribir nada / plan, writing nothing
./glot/glot.sh install      # copia estable, enlace, completado y bloque del rc
./glot/glot.sh uninstall    # lo deshace, idempotente / undoes it, idempotent
```

| Qué deja / What it leaves | Dónde / Where |
|---------------------------|---------------|
| Copia estable (`glot.sh` + `data/` + `prompts/` + `completions/`) | `~/.local/share/glot/` |
| Enlace en el `PATH` | `~/.local/bin/glot` |
| Completado de bash · de zsh | `~/.local/share/bash-completion/completions/glot` · `~/.zsh/completions/_glot` |
| Bloque del rc, entre `# >>> glot (install) >>>` y `# <<< glot (install) <<<` | `~/.bashrc` · `~/.zshrc` |

> **ES:** El bloque carga la **copia**, no el clon: mover o borrar el repositorio no rompe la instalación, y `doctor` dice si la copia se quedó vieja (`install_stale:`) respecto al clon y si la capa está activa en esa shell (`shell_loaded:`). Lo instalado **solo** cambia cuando se repite `install`; por eso la rama `main` debe quedar siempre en un estado cargable.
> **EN:** The block loads the **copy**, not the clone: moving or deleting the repository does not break the installation, and `doctor` reports whether the copy went stale (`install_stale:`) against the clone and whether the layer is active in that shell (`shell_loaded:`). What is installed **only** changes when `install` runs again; that is why `main` must always stay in a loadable state.

> **ES:** La copia congela lo que copió (`glot.sh`, `data/`, `prompts/` y `completions/`), así que **cualquier cambio en `glot/` —código, datos o plantillas— exige repetir `install`** para que la capa cargable y el clon digan lo mismo. Desde la **v1.1.0** `install.meta` guarda tres huellas (`sha` de todo lo que viaja con la copia, `script_sha` y `data_sha`) y `doctor` informa `install_stale:` y `install_data:` (`ok`/`stale`), así que una copia con el catálogo de datos viejo ya no pasa por buena.
> **EN:** The copy freezes what it copied (`glot.sh`, `data/`, `prompts/` and `completions/`), so **any change under `glot/` —code, data or templates— requires running `install` again** so that the loadable layer and the clone agree. Since **v1.1.0** `install.meta` stores three fingerprints (`sha` for everything that travels with the copy, `script_sha` and `data_sha`) and `doctor` reports `install_stale:` and `install_data:` (`ok`/`stale`), so a copy with a stale data catalogue no longer passes as good.

### 🤝 Delegados de `ask` / `ask` delegates

**ES:** `ask` envía el encargo a la ruta `copilot`, `antigravity` u
`open-router`. Las órdenes `GLOT_DELEGATE_COP` y `GLOT_DELEGATE_AGY` viven en
el entorno del autor; OpenRouter usa la orden de Copilot con configuración BYOK.
El encargo incluye rutas absolutas para que el delegado encuentre las fuentes
del monorepo desde el submódulo. Las rutas, los modelos autorizados por encargo
y sus límites se describen en [`docs/VALIDATION.md`](docs/VALIDATION.md).

**EN:** `ask` sends the request through the `copilot`, `antigravity` or
`open-router` route. `GLOT_DELEGATE_COP` and `GLOT_DELEGATE_AGY` commands
belong to the author's environment; OpenRouter uses the Copilot command with
BYOK configuration. Requests include absolute paths so delegates can find
monorepo sources from the submodule. See [`docs/VALIDATION.md`](docs/VALIDATION.md)
for route-specific models and limits.

```bash
# el encargo llega por stdin y glot resuelve {root}, {spec}, {module_dir} y {model}: la
# línea no lleva tu ruta ni la clave, así que `install` te la imprime para
# pegarla en tu rc. En AGY la opción es `--model` (el binario **no** define `-m`)
export GLOT_DELEGATE_COP='copilot -C {module_dir} -p "$(cat)" --add-dir {root} --allow-all-tools {reasoning_args}'
export GLOT_DELEGATE_AGY='agy --model {model} -p "$(cat)" --add-dir {root}'
./glot/glot.sh ask --delegate copilot contract_stub ada algorithms/data_structures_basics
./glot/glot.sh ask --delegate antigravity docs-module ada algorithms/data_structures_basics
./glot/glot.sh doctor | grep '^delegate_'   # delegate_cop: / delegate_agy:
./glot/glot.sh set antigravity-model argon      # alias de AGY para este sprint
./glot/glot.sh set copilot-model default        # alias de Copilot para este sprint
```

**ES:** Las preferencias `antigravity-model`, `copilot-model` y
`open-router-model` aceptan alias de `glot delegates` y sobreviven a `finish`.
Copilot guarda el id resuelto. La prioridad es `--model` > entorno de la ruta >
estado > perfil; todas las selecciones respetan los encargos autorizados.
En Copilot, Haiku `high` cubre economy, Terra balanced y Sonnet deep. AGY y
OpenRouter mantienen sus propios modelos y esfuerzos; el default de OpenRouter
no admite esfuerzo explícito.

**EN:** The `antigravity-model`, `copilot-model` and `open-router-model`
preferences accept aliases from `glot delegates` and survive `finish`. Copilot
stores the resolved ID. Precedence is `--model` > route environment > state >
profile; every selection must be allowed for the request. Copilot uses Haiku
`high` for economy, Terra for balanced and Sonnet for deep. AGY and OpenRouter
retain their own models and effort settings; OpenRouter's default does not
accept an explicit effort.

**ES:** **Cambiar de modelo no toca el repositorio** cuando se usa `--model`,
una variable de entorno o una preferencia de estado. Por ejemplo,
`glot set copilot-model <alias>` persiste hasta `glot unset copilot-model`.
Para cambiar un default versionado se actualiza el catálogo o la plantilla que
corresponda; consulta [`data/README.md`](data/README.md).

**EN:** **Changing the model does not touch the repository** when using
`--model`, an environment variable or a state preference. For example,
`glot set copilot-model <alias>` persists until `glot unset copilot-model`.
Changing a versioned default means updating the applicable catalogue or
template; see [`data/README.md`](data/README.md).

**ES:** Las credenciales son externas y nunca se guardan en el repositorio.
Solo la ruta explícita `open-router` configura el proveedor BYOK; una
configuración heredada incompatible bloquea la ejecución. Consulta
[`docs/VALIDATION.md`](docs/VALIDATION.md) antes de configurarla.

**EN:** Credentials are external and never stored in the repository. Only the
explicit `open-router` route configures the BYOK provider; conflicting inherited
configuration blocks execution. See [`docs/VALIDATION.md`](docs/VALIDATION.md)
before configuring it.

---

## 🌿 Rama y flujo / Branch & flow

**ES:** Al ser un cambio solo-monorepo, sigue la regla de [`docs/CONTRIBUTING.md`](../docs/CONTRIBUTING.md): una rama corta por versión, `chore/repo/glot-v0.X`, fusionada en `main` cuando el snapshot ya está en `versions/`. Así `main` nunca queda con un `glot.sh` a medias que rompa los shells nuevos. Esa es también la **puerta de entrada**: ninguna versión se empieza a implementar sin el snapshot de la anterior en `versions/`; si falta, se copia primero y después se reanuda la implementación.

**EN:** As a monorepo-only change, follow [`docs/CONTRIBUTING.md`](../docs/CONTRIBUTING.md): one short branch per version, `chore/repo/glot-v0.X`, merged into `main` once the snapshot is in `versions/`. That way `main` never keeps a half-finished `glot.sh`.

---

## 🧭 Gobernanza / Governance

- **ES:** `glot/` vive en el repositorio raíz (no en ningún submódulo) y no entra en los contadores del roadmap. Está documentado en la raíz: sección «Herramientas del monorepo» de [`README.md`](../README.md), scope `glot` y cierre de versión en [`docs/CONTRIBUTING.md`](../docs/CONTRIBUTING.md), límite del tooling en [`AGENTS.md`](../AGENTS.md), mención en [`docs/index.md`](../docs/index.md) (sitio GitHub Pages) y entrada en [`CHANGELOG.md`](../CHANGELOG.md).
- **EN:** `glot/` lives in the root repository (not in any submodule) and is not part of the roadmap counters. It is documented at the root: the "Monorepo tooling" section in [`README.md`](../README.md), the `glot` scope and version closing in [`docs/CONTRIBUTING.md`](../docs/CONTRIBUTING.md), the tooling boundary in [`AGENTS.md`](../AGENTS.md), a mention in [`docs/index.md`](../docs/index.md) (GitHub Pages site) and an entry in [`CHANGELOG.md`](../CHANGELOG.md).
