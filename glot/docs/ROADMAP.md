# 🧭 Roadmap de `glot` / `glot` roadmap

**ES:** Capas, versiones y el criterio que decide en qué orden llegan. La versión viva y su log están en [`VERSIONS.md`](VERSIONS.md); el ciclo que estas capas sirven está en [`SPRINT.md`](SPRINT.md) y, como norma del monorepo, en [`../../docs/WORKFLOW.md`](../../docs/WORKFLOW.md).

**EN:** Layers, versions and the rule that decides their order. The live version and its log are in [`VERSIONS.md`](VERSIONS.md); the cycle these layers serve is in [`SPRINT.md`](SPRINT.md) and, as monorepo policy, in [`../../docs/WORKFLOW.md`](../../docs/WORKFLOW.md).

**ES:** La v2.0.3 automatiza en `scaffold` los artefactos repetibles conocidos
(incluidos Makefiles declarados y `.gitignore`) y avisa cuándo queda análisis
idiomático para el delegate 4a. `build` queda como salvaguarda excepcional y
preserva la suite. La política compartida de delegación de la v2.0.2 mantiene la
prioridad `data_structures_basics` → `numbers`, con agrupación por tema y
lenguaje y sin cambiar modelos. La verificación se registra en [`VERSIONS.md`](VERSIONS.md).

**EN:** v2.0.3 automates known repeatable artifacts in `scaffold` (including
declared Makefiles and `.gitignore`) and announces when idiomatic analysis remains
for the 4a delegate. `build` is an exceptional safeguard and preserves the suite.
The v2.0.2 shared delegation policy retains `data_structures_basics` →
`numbers` priority, with topic- and language-aware grouping and unchanged models.
Verification is recorded in [`VERSIONS.md`](VERSIONS.md).

**ES:** **v2.1.0** está cerrada con las limitaciones de verificación indicadas
abajo. El autor instaló la copia final y `doctor` confirmó `install_stale: no`.
Su alcance acordado incluye
`--delegate antigravity|copilot|open-router`, configuración BYOK por ruta,
overrides autorizados por encargo y revisión del scaffold de los 50 lenguajes.
El script integrado se identifica como **2.1.0**. Los resultados y límites de
la revisión de scaffold y runner están registrados; el catálogo de 50 lenguajes
no demuestra por sí solo una comprobación nativa de los 50. El harness completo
no se ejecutó y el target homologado de C++ quedó pendiente al cierre, antes
de su verificación posterior en v2.2.0. El fix planificado v2.1.1 se incorporó
a v2.2.0 para la verificación aislada del harness; la
sincronización general de helpers de build queda para una versión posterior.
Los casos medidos y pendientes se registran en [`VERSIONS.md`](VERSIONS.md) y aquí.
v2.0.3 quedó archivada como snapshot exacto antes de editar código.

**EN:** **v2.1.0 is closed** with the verification limitations noted below.
The author installed the final copy and `doctor` confirmed `install_stale: no`.
Its agreed scope includes three
explicit delegate routes, route-specific BYOK configuration, authorized
per-request overrides and a 50-language scaffold review. The integrated
script identifies as **2.1.0**. Scaffold and runner results and limitations
are recorded; a 50-language catalog does not establish 50 native checks. The
full harness was not run and the homologated C++ target was pending at closure,
before subsequent verification in v2.2.0. Planned fix v2.1.1 was incorporated
into v2.2.0 for isolated harness verification; general
build-helper synchronization belongs to a later version. Results are recorded in
[`VERSIONS.md`](VERSIONS.md) and this roadmap.
v2.0.3 was archived before code edits.

**ES:** La revisión corrigió los esqueletos Java, JavaScript, PHP, Ruby,
ReScript y TypeScript: POM/clase Maven ejecutables, configuración npm/Jest,
configuración PHPUnit/Composer, declaración de RSpec y configuraciones de
ReScript/Jest y TypeScript/Jest. Julia evita el falso verde con un runner vacío
y ya configura el entrypoint estándar de `Pkg.test()`;
C++ genera configuración Bazel funcional, y PHPUnit y el runner R fallan sin
casos aprobados. LuaRocks `init` no crea la configuración `.busted`; el
scaffold ahora la crea sin reemplazar archivos propios.
Los resultados y límites de los demás lenguajes están registrados en el log.

**EN:** The review corrected the Java, JavaScript, PHP, Ruby, ReScript and
TypeScript skeletons: a buildable Maven POM/class, npm/Jest configuration,
Composer/PHPUnit configuration, RSpec declaration, and ReScript/Jest and
TypeScript/Jest configuration. Julia now prevents a false green from an empty
runner; C++ generates functional Bazel configuration and PHPUnit fails on an
empty suite; the R runner also fails when no test cases pass. LuaRocks `init`
does not create `.busted`; scaffold now adds it without replacing authored
files. Results and limitations for the other languages are recorded in the log.

---

## 🎯 Objetivo / Goal

### v2.2.0 — evolución de Glot / Glot evolution

**ES:** Trabajo iniciado en la rama `feat/repo/glot-v2-2-0`. Migrar la
herramienta de `scripts/` a `glot/`, preservando sus snapshots y actualizando
las referencias técnicas necesarias. La integración explícita posterior a
`save 8` cambiará a `main` y fusionará localmente la rama del sprint; los
pushes y cambios de directorio seguirán siendo del autor. Ante trabajo sucio,
un merge en curso o un conflicto, detenerse sin descartar cambios. Los
encargos documentales informarán SÍ/NO para su propio paso, sin presentar
como bloqueo el registro del roadmap que corresponde a un paso posterior.

Esta versión incorpora la vía aislada sin `use` ni `ask` prevista para
v2.1.1 y un diagnóstico seguro de artefactos versionados; no ocultará cambios
del árbol ni modificará submódulos durante el desarrollo. Los casos más
amplios de sincronización de build quedan pendientes.

**EN:** Work started on `feat/repo/glot-v2-2-0`. Move the tool from `scripts/`
to `glot/`, preserving archived snapshots and updating necessary technical
references. Explicit post-`save 8` integration will switch to `main` and merge
the sprint branch locally; pushes and directory changes remain the author's.
Stop without discarding changes on a dirty worktree, existing merge or conflict.
Documentation requests report YES/NO for their own step without treating
the later roadmap update as a blocker.

This version includes the isolated path without `use` or `ask` planned for
v2.1.1 and safe diagnostics for tracked artifacts; it will not hide worktree
changes or modify submodules during development. Broader build synchronization
remains pending.

**ES — cierre:** el traslado, los resultados SÍ/NO de los encargos,
`integrate` y `artifacts` forman parte de v2.2.0. El harness aislado cubre estos
flujos y el ciclo PHP de `new`, `scaffold`, evidencia y cierre con repositorios
y ejecutables sintéticos. También cubre `finish` con evidencia roja y
reanudación, usando un remoto local temporal; no sustituye al harness histórico,
que no se ha ejecutado, ni verifica una toolchain real. El runner C++ también
se comprueba con salidas simuladas. La verificación
documental general continúa con una discrepancia previa de registros de
auditoría (31/32). La versión se cierra con esos límites. `pointer` rechaza
argumentos inválidos antes de intentar consultar el remoto.
`finish` conserva y enumera las preferencias de las tres rutas al limpiar el
estado del sprint. El harness aislado también comprueba la protección y
limpieza de Git anidado con repositorios y un generador sintéticos.

**EN — closure:** the move, YES/NO request outcomes, `integrate` and
`artifacts` are part of v2.2.0. The isolated harness exercises these flows and
the PHP `new`, `scaffold`, evidence and closure cycle with synthetic repositories
and executable stubs. It also exercises `finish` with red evidence and recovery
using a temporary local remote; it does not replace the historical harness,
which has not been run, or verify a real toolchain. C++ runner cases also use
stubbed output. General documentation
verification still has a pre-existing audit-record discrepancy (31/32). The
version is closed with these limitations. `pointer` rejects invalid arguments before
attempting to contact its remote.
`finish` preserves and reports the three route preferences when clearing the
sprint state. The isolated harness also checks nested-Git protection and
cleanup with synthetic repositories and a stub generator.

**ES — C++:** `glot test` ejecutó el target homologado de
`data_structures_basics` en una copia aislada: cuatro tests aprobados con
Bazel 7.1.1 y Google Test 1.15.2, sin red ni cambios en el submódulo. Se usaron
el lockfile local ignorado y una copia de la caché; el resultado no garantiza
que una instalación limpia pueda resolver las dependencias.

**EN — C++:** `glot test` executed the homologated `data_structures_basics`
target in an isolated copy: four tests passed with Bazel 7.1.1 and Google Test
1.15.2, without network access or changes to the submodule. The run used the
local ignored lockfile and a copied cache; it does not establish that a clean
installation can resolve the dependencies.

**ES — modelos:** para Copilot, `economy` pasa a `claude-haiku-5.5` con
esfuerzo `high`; Hydrogen sigue disponible como override de su categoría. Los
modelos y esfuerzos efectivos de AGY y OpenRouter se conservan. Se comprueba
el enrutamiento aislado; no se ha ejecutado inferencia con una cuenta.

**EN — models:** Copilot `economy` changes to `claude-haiku-5.5` with `high`
effort; Hydrogen remains an override for its category. AGY and OpenRouter keep
their effective models and effort levels. Isolated routing is tested, not
account inference.

**ES — revisión para cierre:** la migración conserva los 37 snapshots previos;
el harness aislado pasa 262 comprobaciones y detecta un fallo deliberado.
Quedan explícitamente fuera el harness histórico completo (ejecuta `use` y
`ask`), la inferencia con cuentas y la resolución C++ desde una instalación limpia. La
comprobación documental general falla por una discrepancia académica previa,
fuera del alcance de Glot. El autor autorizó el cierre con esos límites.

**EN — closure review:** the migration preserves all 37 previous snapshots;
the isolated harness passes 262 checks and detects an intentional failure.
The full historical harness (which runs `use` and `ask`), account inference and
C++ dependency resolution from a clean installation remain outside that
verification. General documentation checks fail on a pre-existing academic
discrepancy outside Glot's scope. The author authorized closure with those limits.

**ES — preparación:** se comprobó que los archivos que determinan la
discrepancia de auditorías no cambiaron respecto a la base de la rama. El
harness histórico no ofrece una selección que excluya `use` y `ask`; no se
ejecutó ni se declara equivalente al subconjunto aislado. El autor instaló la
copia de desarrollo y comunicó `glot version`
y `glot doctor`: versión `2.2.0-dev`, instalación y datos al día; AGY informa
2/3 modelos de perfil y 2/2 alias. El script, datos, prompts y completados
instalados coincidían con el clon antes del cambio de versión. Esto no verifica
inferencia. Debe repetirse `install` para usar la versión final.

**EN — preparation:** the files determining the audit discrepancy were checked
against the branch base and have not changed. The historical harness has no
selection excluding `use` and `ask`; it was not run and is not represented as
equivalent to the isolated subset. The author installed the development copy
and reported `glot version` and
`glot doctor`: version `2.2.0-dev`, installation and data current; AGY reports
2/3 profile models and 2/2 aliases. The installed script, data, prompts and
completions matched the checkout before the version change. This does not
verify inference. `install` must be repeated to use the final version.

### v2.1.1 planificada — verificación aislada / Planned v2.1.1 — isolated verification

**ES:** Alcance incorporado a v2.2.0. La vía aislada versionada cubre un
subconjunto sin ejecutar `glot use` ni `glot ask`, ni
siquiera en modo ensayo. `prompt` se comprueba por su salida y no se invoca
ningún delegado real. La cobertura y las omisiones se documentan en el
[`README`](../README.md); no sustituye al harness histórico completo.

**EN:** Scope incorporated into v2.2.0. The versioned isolated path covers a
subset without executing `glot use` or `glot ask`,
even in dry-run mode. It checks `prompt` output without invoking real delegates.
Coverage and omissions are documented in the [`README`](../README.md); it does
not replace the full historical harness.

- Aislar raíz, estado, HOME, datos y repositorios de prueba; no modificar el
  monorepo, sus submódulos ni el estado real. Sin red, credenciales ni remotos
  reales; cualquier Git necesario debe permanecer en un directorio temporal.
  / Isolate root, state, HOME, data and test repositories; no real worktree,
  state, network, credentials or remote repositories.
- Conservar las regresiones existentes; informar qué grupos se ejecutaron,
  cuáles se omitieron y por qué, y devolver fallo ante errores. La vía limitada
  no debe presentarse como cobertura completa de `use` o `ask`.
  / Preserve existing regressions, report executed and skipped groups and reasons,
  and fail on errors; do not claim coverage of omitted verbs.
- Documentar el comando y sus límites, y comprobar en un entorno aislado que
  detecta un fallo deliberado sin invocar los verbos excluidos.
  / Document the command and limitations and verify that an intentional failure
  is detected without invoking the excluded verbs.

### Alcance acordado de v2.1.0 / Agreed v2.1.0 scope

**ES:** El documento temporal de preparación fue retirado por el autor; las
decisiones permanecen aquí. El cierre conserva las limitaciones indicadas arriba:

- `--delegate antigravity|copilot|open-router`, sin `--provider`; OpenRouter
  usa Copilot CLI BYOK, no otro agente.
- Perfiles independientes del id de modelo; Flash para economía en AGY,
  Terra para contrato/build nativo, Sonnet para suite/implement/fix/refactor.
  OpenRouter conserva Qwen y sus alternativas económicas.
- Overrides por ruta y encargo: Argon solo documentación; Sol/Kimi como
  alternativas balanced; Opus como escalado deep. Todas las fuentes de selección
  pasan las mismas restricciones, sin fallback silencioso.
- BYOK separa endpoint, protocolo, identidad/wire model y tokens; esfuerzo
  equivalente comprobado, sin inventar compatibilidad. Credenciales privadas
  externas; AI credits no son presupuestos monetarios BYOK ni cuotas AGY.
- `ask`/`validate`, catálogos, ayuda, completado, `doctor`, instalación y
  estado comparten la resolución; no filtrar configuración BYOK a rutas nativas.
- Revisión de los 50 scaffolds contra catálogo, guía y bases del mismo
  lenguaje; comprobación nativa o pendiente explícito. Acciones repetibles
  en comandos, no notas del agente; dry-run, rerun, referencias y contenido
  previo protegidos. No imponer `src/test` a todos los lenguajes.
- DeepSeek y los audits siguen manuales y fuera de glot; no modificar
  submódulos, contadores académicos ni credenciales.

**EN:** The author removed the temporary preparation document; these decisions
remain authoritative. Complete explicit routing, model-independent profiles,
constrained overrides, verified BYOK adapters and isolated configuration across
every CLI surface. Review all 50 scaffolds with native checks or explicit pending
status, protect reruns and authored contents, and keep academic modules and
manual audits outside this release.

### Fix: Git anidado del generador / Fix: generator-created nested Git

**ES:** Reportado el 2026-11-08 en Crystal. Al inicializar un módulo,
`crystal init lib` puede crear un `.git/` dentro de su carpeta. Desde allí,
`glot` detecta esa carpeta como raíz y busca otro estado: `get lang` pierde
la clave y `scaffold` informa que faltan datos del sprint aunque el estado
del monorepo esté completo. El autor tuvo que retirar la carpeta manualmente;
ni `scaffold` ni su delegado resolvieron el caso entonces. El reporte motivó
el fix de `new` y `scaffold` descrito abajo.

**EN:** Reported on 2026-11-08 for Crystal. A generated module-local `.git/`
shadows the enclosing submodule/monorepo, selecting a different state file.
The author had to remove it manually; neither scaffold nor its delegate
handled it at the time. This report prompted the `new`/`scaffold` fix below.

**ES:** Fix aplicado a `new` y `scaffold`: ambos inspeccionan y retiran Git
solo cuando su estructura vacía es reconocible y segura; desde un módulo con
Git anidado se resuelve el estado del superproyecto. `scaffold --dry-run`
informa la limpieza prevista sin modificarlo. Los Git ambiguos, con commits,
remotos o configuración propia permanecen protegidos; las retiradas
incondicionales del catálogo se eliminaron.

**EN:** Fix applied to `new` and `scaffold`: both inspect and remove Git only
when its empty structure is recognizable and safe; a module-local nested Git
resolves the enclosing superproject's state. `scaffold --dry-run` reports the
planned cleanup without changing it. Ambiguous Git, repositories with commits,
remotes or authored configuration remain protected; unconditional catalog
removals were removed.

Criterios de aceptación / Acceptance criteria:

- Resolver el monorepo y su estado desde dentro del módulo **antes** de
  ejecutar scaffold, incluso si existe el Git anidado. No requerir otro
  `use`, un `GLOT_ROOT` manual ni crear un segundo estado.
  / Resolve the enclosing monorepo and existing state before scaffold,
  without another `use`, manual root override or duplicate state.
- `glot scaffold` retira automáticamente el `.git/` generado dentro del
  módulo, preserva los casos ambiguos y no modifica Git en `--dry-run`; es una
  operación de tooling, no una tarea del delegate ni del autor. Donde el
  inicializador admita una opción nativa comprobada, evitar crearlo en `new`,
  pero también resolver módulos ya generados.
  / Scaffold removes generator-created module-local Git itself; use a verified
  native opt-out during initialization where available, and handle existing modules.
- Limitar la retirada al directorio `.git/` del módulo reconocido; preservar
  el gitfile del submódulo, el Git del lenguaje/monorepo y todo el contenido
  fuente. No borrar Git con commits, remotos o trabajo propio no identificado
  como artefacto del generador: detenerse con diagnóstico explícito.
  / Scope cleanup to verified generated metadata; preserve submodule gitfiles,
  enclosing repositories and sources, and explicitly block ambiguous authored Git.
- Revisar los 50 inicializadores y las retiradas actuales de `.git`, no solo
  Crystal; reemplazar eliminaciones incondicionales por la misma protección.
  / Review all initializers and existing unconditional Git cleanup consistently.
- Añadir regresiones para invocación desde raíz, submódulo y módulo con Git
  anidado: mismo `path`/sprint, limpieza real, rerun idempotente, dry-run sin
  cambios y preservación/bloqueo de Git ajeno. Validar Crystal y los demás
  generadores afectados; no considerar el fix cerrado solo por documentarlo.
  / Test state identity, actual cleanup, reruns, non-mutating dry-run and
  authored Git protection across Crystal and other affected generators.

### Fix cerrado: scaffold incompleto y aviso ausente / Closed fix: incomplete scaffold and missing handoff

**ES:** Reportado el 2026-11-09 en D. `glot scaffold` imprimió
`rm -f source/app.d && rm -rf .git && touch .gitignore`, anunció garantizar
`.gitignore` y terminó sin indicar el trabajo pendiente del delegate scaffold.
El listado aportado mostró solo `dub.sdl` y `source/`; al ser `ls` sin `-a`,
no demuestra ausencia de `.gitignore`. El catálogo actual de D no declara
creación adicional de estructura/archivos ni completado delegado (nota `-`).
Revisar el alcance faltante contra la guía y las bases homologadas, sin asumir
que imprimir una orden prueba que existen todos los artefactos requeridos.

**EN:** Reported on 2026-11-09 for D. Scaffold printed cleanup and ignore-file
commands but gave no pending delegate handoff. Plain `ls` cannot establish
whether `.gitignore` exists. D's current catalog declares neither additional
layout/file creation nor a delegate completion note. Verify required artifacts
against the guide and homologated bases rather than treating printed commands
as evidence of a complete scaffold.

Cierre verificable / Verified closure:

- Revisar D y los demás lenguajes: ejecutar desde `glot scaffold` todos los
  `mkdir`, `touch`, configuraciones y runners repetibles que correspondan a
  su layout idiomático. No imponer carpetas genéricas ni delegar comandos
  deterministas; preservar contenido propio y evitar borrados incondicionales.
  / Execute all required deterministic setup in tooling, preserving native
  layouts and authored content instead of delegating shell operations.
- Comprobar los artefactos reales, incluidos archivos ocultos y contenido
  mínimo requerido; un archivo vacío no sustituye una configuración funcional.
  Si falla un paso o falta un resultado exigido, informar el error explícitamente.
  / Check actual artifacts, hidden files and required contents, with explicit
  failures for missing outputs rather than success-shaped completion.
- Si queda análisis o adecuación idiomática para el delegate scaffold,
  anunciarlo al terminar, con el encargo y lo pendiente; mantener coherentes
  catálogo, guía y salida. No presentar esa situación como scaffold completo.
  / Explicitly identify remaining delegate work and its request, consistently
  across catalog, guide and terminal output.
- Añadir regresiones de D y casos equivalentes: artefactos esperados,
  `.gitignore`, aviso de completado cuando corresponda, errores visibles,
  rerun sin pérdida de contenido y dry-run sin modificaciones.
  / Test required artifacts, hidden files, handoff messages, visible failures,
  non-destructive reruns and non-mutating dry-run.

**ES — Cierre:** los criterios están cubiertos por las pruebas de D en
`scripts/tests/glot_test.sh`: `.gitignore`, fuente, `test/`, configuración
unittest, rerun, contenido propio, symlinks y salida nativa sin tests/fallida.

**EN — Closure:** the criteria are covered by the D tests in
`scripts/tests/glot_test.sh`: `.gitignore`, source, `test/`, unittest
configuration, rerun, authored content, symlinks and native empty/failing runs.

**ES — D (2026-11-24):** `dub describe --data=source-files` no basta para
probar qué tests ejecuta DUB: la base homologada listaba solo `source/`, y
`dub test` devolvía 0 incluso con una aserción fallida en `test/`. El scaffold
ahora reconoce también el manifiesto simple de biblioteca homologado, incluso
con líneas vacías, y añade `test/` solo a `unittest`; una copia pasó de falso
verde a fallo detectado,
con rerun idempotente. No se modificó el submódulo. Los manifiestos D no
reconocidos conservan el contenido y requieren adaptación explícita. `d_test.sh`
ejecuta la base homologada en una copia temporal con esa configuración,
valida que haya bloques `unittest` y propaga fallos sin modificar el submódulo.

**EN — D (2026-11-24):** `dub describe --data=source-files` alone does not
prove which tests DUB executes: the homologated base listed only `source/`,
and `dub test` returned 0 even with a failing assertion under `test/`.
Scaffold now also recognizes the homologated simple library manifest,
including blank lines, and adds `test/` only to `unittest`; an isolated copy
changed from false green to a detected failure, with an idempotent rerun. The
submodule was not modified. `d_test.sh` runs the homologated base in a
temporary copy with this configuration, validates that `unittest` blocks
exist, and propagates failures without changing the submodule.
Unrecognized D manifests remain preserved and require explicit review.

**ES — Julia (2026-11-24):** la salida real de `Pkg.generate` trae una muestra
en minúsculas y `Pkg.test()` exige `test/runtests.jl`, no el runner
`test/run_tests.jl` de glot. El scaffold adapta solo la muestra y el manifiesto
generado reconocidos, añade `Test` y el adaptador, y conserva variantes propias.
La prueba aislada detectó el sentinel sin suite y pasó tras conectarla; el
módulo homologado también pasó 24/24 con `Pkg.test()` y con el runner directo.

**EN — Julia (2026-11-24):** actual `Pkg.generate` output contains a lowercase
sample and `Pkg.test()` requires `test/runtests.jl`, not glot's
`test/run_tests.jl` runner. Scaffold adapts only the recognized generated
sample and manifest, adds `Test` and the adapter, and preserves authored
variants. The isolated test detected the no-suite sentinel and passed after
connecting it; the homologated module also passed 24/24 through `Pkg.test()`
and its direct runner.

**ES — Hallazgo Forth (2026-11-22):** al ejecutar una aserción fallida con
`test.forth` de la base `data_structures_basics`, el reporte indicó un fallo
pero Gforth devolvió código 0. El scaffold en desarrollo incorpora un
`test-report` que devuelve 1 ante fallos; los frameworks ya existentes
requieren revisión por separado.

**EN — Forth finding (2026-11-22):** a failing assertion using the homologated
base's `test.forth` was reported but Gforth exited 0. The development
scaffold's `test-report` exits 1 on failures; existing frameworks need a
separate review.

**ES — Hallazgo Grain (2026-11-22):** una prueba aislada con el framework
de `data_structures_basics` reportó un caso fallido pero `grain run` devolvió
0: `printSummary` devuelve una bandera que el runner no comprueba. El
scaffold incorpora `TestStatus.finish` para convertir la bandera en código de
salida y actualiza el runner vacío anterior reconocido; el framework aún debe
adaptarse al dominio. Los módulos existentes requieren revisión por separado.

**EN — Grain finding (2026-11-22):** an isolated failing case using the
homologated framework was reported but `grain run` exited 0: the runner
ignores the flag returned by `printSummary`. Scaffold now provides
`TestStatus.finish` to translate that flag into an exit status and upgrades
the recognized previous empty runner. Framework adaptation and review of
existing modules remain open.

**ES — Prolog (2026-11-22):** las bases usan `consult/1` y no declaran un
módulo con exportaciones vacías; el scaffold preserva fuentes o crea una vacía.
El comando en desarrollo recoge todas las suites `*_test.pl` y `*_tests.pl`,
informa scaffold vacío y rechaza suites sin casos ejecutados. Validado con las
tres suites de `numbers` y con `calculator`, cuyo nombre difiere del id.

**EN — Prolog (2026-11-22):** the bases use `consult/1` without an empty-export
module declaration; scaffold preserves or creates an empty source. The
development command collects all `*_test.pl` and `*_tests.pl` suites, reports
an empty scaffold and rejects suites with no executed cases. Verified against
all three `numbers` suites and `calculator`, whose name differs from its id.

**ES — Hallazgo Perl (2026-11-22):** en un laboratorio aislado,
`prove --ext=.pl` devolvió código 0 y `Result: NOTESTS` tanto con el
directorio de pruebas vacío como con una suite que solo declara
`plan skip_all`. El comando en desarrollo usa la selección de archivos de
prove y su harness TAP, pero falla si no hay suites o si todos los casos se
omiten. Verificado con las bases `numbers` y `data_structures_basics`; el
scaffold vacío requiere una suite antes de validar.

**EN — Perl finding (2026-11-22):** in an isolated laboratory, `prove
--ext=.pl` returned exit code 0 and `Result: NOTESTS` both for an empty test
directory and for a suite with only `plan skip_all`. The development command
uses prove's file selection and TAP harness but fails when there are no suites
or all cases are skipped. Verified with the `numbers` and
`data_structures_basics` bases; an empty scaffold needs a suite before validation.

**ES — Raku (2026-11-22):** el scaffold preserva la fuente y el `.gitignore`
existentes, rechaza rutas simbólicas y crea patrones de precompilación cuando
falta el ignore. En `numbers`, `prove6` ejecutó tres suites. En un directorio
vacío devolvió código 0 con `Result: NOTESTS`. Con dos casos omitidos también
devolvió 0 y `Result: PASS`. El comando en desarrollo usa el descubrimiento y
harness de prove6 y rechaza suites ausentes, ejecuciones incompletas y casos
todos omitidos. Se verificaron `numbers` y `data_structures_basics`.

**EN — Raku (2026-11-22):** scaffold preserves existing source and ignore files,
rejects symbolic paths and creates precompilation patterns when the ignore file
is missing. In `numbers`, `prove6` ran three suites. For an empty directory it
returned exit code 0 with `Result: NOTESTS`. With two skipped cases it also
returned 0 and `Result: PASS`. The development command uses prove6's discovery
and harness but rejects missing suites, incomplete runs and entirely skipped
cases. Verified against `numbers` and `data_structures_basics`.

**ES — Rexx (2026-11-22):** el scaffold preserva fuentes y rechaza rutas
simbólicas. `rexx_test.sh` ejecuta todas las suites `test/*.rexx` y valida
los contadores impresos por ooRexxUnit, rechazando fallos, errores y ejecuciones
vacías. `glot test` antes rechazaba las dos suites de `numbers` como ambiguas;
una prueba aislada de ooRexxUnit informó una
aserción fallida y devolvió 0. En esa prueba, `exit (aResult~failureCount +
aResult~errorCount > 0)` devolvió 1. `rexx_test.sh` resuelve la selección
múltiple ejecutando cada fichero `test/*.rexx` en un proceso y valida sus
contadores sin modificar ni ocultar las suites existentes.
En una prueba adicional, `.Package~new` ejecutó el cuerpo principal de la
suite al cargarla; descubrir clases y ejecutarlas otra vez duplicaría los
tests y sus posibles efectos. Un prototipo con `CALL` y una subclase instalada
mediante `ooRexxUnit.default.TestResult.Class` capturó los resultados sin
repetir las suites homologadas de `numbers` y `data_structures_basics`;
detectó una aserción fallida, una suite vacía y `exit 7`. No es una solución:
una suite sintética ejecutó un test aprobado con el resultado predeterminado
y otro fallido con `.TestResult~new` explícito; el prototipo devolvió 0. Es
necesario detectar también resultados proporcionados explícitamente y cambios
en la configuración sin generar falsos verdes. Un segundo prototipo envolvió
los métodos de ejecución de `TestSuite` y `TestCase`: detectó ese fallo con
resultado explícito y rechazó una suite vacía. Todavía necesita garantizar
que los overrides de `execute` no esquiven la instrumentación y que sus
errores no se pierdan al retornar de `CALL`; ese prototipo se descartó.
`rexx_test.sh` no instrumenta ni vuelve a ejecutar las clases: inicia cada
fichero de suite una vez, exige contadores completos y rechaza fallos aunque
ooRexxUnit salga con código 0. La regresión cubre selección múltiple, informes
incompletos y códigos de salida nativos.

**EN — Rexx (2026-11-22):** scaffold preserves sources and rejects symbolic
paths. `rexx_test.sh` runs all `test/*.rexx` suites and validates ooRexxUnit
counters, rejecting failures, errors and empty runs. `glot test` previously
rejected the two `numbers` suites as ambiguous; an isolated ooRexxUnit assertion failure returned 0.
In that test, exiting with the combined failure and error count returned 1.
`rexx_test.sh` resolves multiple-suite selection by running each `test/*.rexx`
file in its own process and validating counters without modifying or hiding
existing suites.
An additional check showed that `.Package~new` executes the suite's main body
on load, so discovering and executing its classes afterward would run tests
and their potential side effects twice. A prototype using `CALL` and a
subclass registered as `ooRexxUnit.default.TestResult.Class` captured results
without repeating the homologated `numbers` and `data_structures_basics`
suites; it detected an assertion failure, an empty suite and `exit 7`. It is not
a solution: a synthetic suite ran a passing test with the default result and
a failing one with an explicit `.TestResult~new`; the prototype returned 0.
Explicit results and configuration changes must also be detected without false
success. A second prototype wrapped `TestSuite` and `TestCase` execution:
it caught the explicit-result failure and rejected an empty suite. It still
needs to ensure `execute` overrides cannot evade instrumentation and that
errors are not lost on return from `CALL`; this prototype was discarded
because overrides and returned errors remain complicated to instrument.
`rexx_test.sh` instead runs each suite file once, requires complete counters
and rejects failures even when ooRexxUnit exits 0. Regression coverage
includes multiple suites, incomplete reports and native process statuses.

**ES — Ballerina (2026-11-23):** en un proyecto aislado, `new` y `scaffold`
produjeron la biblioteca vacía y `tests/lib_test.bal` de la base homologada.
Con Ballerina 2201.13.4, `bal test --offline --test-report` devolvió éxito
sin casos y también con un test deshabilitado. Los informes JSON registraron
cero casos en ambos escenarios y un caso aprobado en una prueba positiva;
un fallo de aserción devolvió código no cero. El runner integrado
`ballerina_test.sh` dirige cada ejecución a un subdirectorio exclusivo de
`target/report`, valida sus contadores, rechaza cero casos y fallos y conserva
la salida nativa. El harness comprueba que un informe anterior no puede sustituir
al ausente en la ejecución actual y rechaza informes JSON incompletos.
En un paquete con dos módulos, uno sin casos y otro con un caso aprobado,
el informe agregó ambos resultados y el comando tuvo éxito. Un parser
prototipo escrito en Ballerina distinguió los informes vacío y aprobado.
También se midió un workspace con dos paquetes y casos aprobados en ambos:
`bal test --offline --test-report --test-report-dir=...` generó un único JSON
agregado con 6/6 aprobados al pasar por el runner integrado. Sigue pendiente
probar otros layouts de workspace y variantes de generación del informe.

**EN — Ballerina (2026-11-23):** in an isolated project, `new` and `scaffold`
produced the empty library and `tests/lib_test.bal` used by the homologated
base. With Ballerina 2201.13.4, `bal test --offline --test-report` succeeded
with no cases and also with a disabled test. JSON reports recorded zero cases
in both scenarios and one passing case in a positive test; an assertion failure
returned nonzero. The integrated `ballerina_test.sh` directs each run to a
dedicated subdirectory under `target/report`, validates its counters, rejects
zero cases and failures, and preserves native output. The harness verifies that
an earlier report cannot replace a missing report from the current run and
rejects incomplete JSON reports.
In a two-module package with no cases in one module and a passing case in the
other, the report aggregated both results and the command succeeded. A
prototype Ballerina parser distinguished empty and passing reports. A workspace
with two packages and passing cases in both was also measured:
`bal test --offline --test-report --test-report-dir=...` generated one
aggregate JSON report with 6/6 passing through the integrated runner. Other
workspace layouts and report-generation variants still need testing.

**ES — Elixir:** Mix 1.20.4 genera una fuente `hello/0` y una suite de
ejemplo que pasa, no la suite del contrato. El scaffold retira la fuente y
sustituye el test por un sentinel fallido solo cuando ambos archivos y
`test_helper.exs` coinciden con los ejemplos verificados y no existen otros
archivos o enlaces en `lib/` o `test/`. Conserva variantes y contenido propio.
`mix test` devuelve éxito tanto sin tests como con todos omitidos; el runner
en desarrollo usa un callback ExUnit, exige al menos un caso aprobado y
rechaza resultados ausentes, múltiples ejecuciones o salidas prematuras.
Acepta mezclas e informa omitidos y excluidos sin sustituir formatters.
También falta verificar otras versiones de Mix.

**EN — Elixir:** Mix 1.20.4 generates a `hello/0` source and a passing
example suite, not the contract suite. Scaffold removes the source and replaces
the test with a failing sentinel only when both files and `test_helper.exs`
match the verified examples and `lib/` and `test/` contain no other files or
links. Authored content and other variants are preserved. `mix test` succeeds
with no tests or all tests skipped; the development runner
uses an ExUnit callback, requires at least one passing case and rejects missing
results, multiple runs and premature exits. It accepts mixed results and reports
skipped and excluded cases without replacing formatters. Other Mix versions
remain unverified.

**ES — Crystal:** Crystal 1.20.2 genera un ejemplo deliberadamente fallido;
sin specs o con todos pendientes, `crystal spec` devuelve éxito. El runner
valida un informe JUnit temporal con Python 3 y exige ejemplos aprobados.
Las dos bases pasaron en copias aisladas con 4 y 10 ejemplos. Otros formatos
y versiones permanecen pendientes.

**EN — Crystal:** Crystal 1.20.2 generates a deliberately failing example;
without specs or when all are pending, `crystal spec` succeeds. The runner
validates a temporary JUnit report using Python 3 and requires passing
examples. Both references passed in isolated copies with 4 and 10 examples.
Other formats and versions remain unverified.

**ES — OCaml:** Dune 3.24.2 generó un test vacío que devuelve éxito.
El scaffold configura Alcotest y añade un sentinel fallido solo para la
plantilla exacta sin otros archivos en `test/`. El runner fuerza la ejecución
y exige un resumen Alcotest no vacío por acción `runtest` en la salida corta
de Dune 3.24.2, ejecutadas en serie. En una prueba nativa rechazó una acción
silenciosa junto a otra aprobada y aceptó dos suites aprobadas; las bases
pasaron en copias aisladas con 4 y 15 casos. Una acción personalizada que
ejecuta varios programas puede ocultar un ejecutable silencioso. Además, una
prueba aislada confirmó que un programa silencioso ejecutado como dependencia
sin etiqueta `runtest` queda oculto por otra suite aprobada. Revisar esas
acciones y otras versiones.

**EN — OCaml:** Dune 3.24.2 generated an empty test that succeeds. Scaffold
configures Alcotest and adds a failing sentinel only for the exact template
without other files in `test/`. The runner forces execution and requires one
nonempty Alcotest summary per sequential `runtest` action in Dune 3.24.2's
short output. A native check rejected a silent action alongside a passing one
and accepted two passing suites; the isolated references passed with 4 and 15
cases. A custom action running multiple programs can hide a silent executable.
An isolated check also confirmed that a silent program run as a dependency
without a `runtest` label is hidden by a passing suite. Review such actions and
other versions.

**ES — Rust:** Cargo 1.98.1 genera un test de ejemplo aprobado y devuelve
éxito con cero casos o solo casos omitidos. El scaffold vacía únicamente la
muestra exacta sin otros fuentes o tests y preserva `src/lib.rs`; crea `tests/`
sin reemplazar contenido. El runner exige resúmenes `libtest` coherentes por
target y al menos un caso aprobado, admite omitidos junto a aprobados y
rechaza targets silenciosos. Una prueba nativa cubrió esos casos y las bases
`data_structures_basics` y `numbers` pasaron con 22 y 10 casos. Otros formatos
de harness y versiones quedan sin verificar.

**EN — Rust:** Cargo 1.98.1 generates a passing sample test and succeeds with
no tests or only ignored tests. Scaffold empties only the exact sample without
other sources or tests, preserves `src/lib.rs`, and creates `tests/` without
replacing contents. The runner requires consistent `libtest` summaries per
target and at least one passing case, permits ignored cases alongside passing
ones and rejects silent targets. Native checks covered those cases; the
`data_structures_basics` and `numbers` references passed with 22 and 10 tests.
Other harness formats and versions remain unverified.

**ES — Vala:** con Meson 1.3.2 y Vala 0.56.16, el helper mueve las muestras
exactas generadas a `src/` y `test/`, actualiza las rutas y reemplaza el test
por un sentinel GLib.Test fallido. `vala_test.sh` compila cada suite y exige
TAP real; rechaza la demo, cero casos, omitidos y fallos. Las bases homologadas
`data_structures_basics` y `numbers` pasan en copias aisladas. Una comprobación
nativa adicional aceptó un caso aprobado y rechazó tanto una suite vacía como
una mezcla de casos aprobados y omitidos.

**EN — Vala:** with Meson 1.3.2 and Vala 0.56.16, the helper moves exact
generated samples to `src/` and `test/`, updates paths and replaces the test
with a failing GLib.Test sentinel. `vala_test.sh` compiles every suite and
requires real TAP; it rejects the demo, zero cases, skips and failures. The
homologated `data_structures_basics` and `numbers` references pass in isolated
copies. An additional native check accepted a passing case and rejected both
an empty suite and a mixture of passing and skipped cases.

**ES — Erlang:** rebar3 3.27.0 generó una fuente vacía y no creó `test/`;
`rebar3 eunit` devolvió éxito con cero casos. El scaffold crea un sentinel
fallido solo para la fuente reconocida sin otros archivos. El runner valida
el resumen nativo, incluidos colores ANSI, y rechaza cero casos y reportes
ausentes o ambiguos. Las dos bases pasaron en copias aisladas con 23 y 10
tests; una ejecución cancelada falló. Otros reporters siguen sin verificar.

**EN — Erlang:** rebar3 3.27.0 generated an empty source and no `test/`;
`rebar3 eunit` succeeded with zero cases. Scaffold creates a failing sentinel
only for the recognized source with no other files. The runner validates the
native summary, including ANSI colors, and rejects zero cases and missing or
ambiguous reports. Both references passed in isolated copies with 23 and 10
tests; a canceled run failed. Other reporters remain unverified.

**ES — Gleam:** Gleam 1.18.1 generó un `main` ejecutable y un test de
ejemplo que pasa; Gleeunit 1.11.0 devolvió éxito sin casos. El scaffold
sustituye solo la pareja exacta y sin otros archivos por un sentinel fallido.
El runner exige un resumen Gleeunit con casos aprobados; acepta mezclas con
omitidos y rechaza resúmenes ausentes o ambiguos. Las bases pasaron en copias
aisladas sin red con 4 y 10 casos; también se verificó el target JavaScript.
Otros reporters y versiones permanecen pendientes.

**EN — Gleam:** Gleam 1.18.1 generated an executable `main` and a passing
example test; Gleeunit 1.11.0 succeeded with no cases. Scaffold replaces
only the exact sample pair without other files with a failing sentinel.
The runner requires a Gleeunit summary with passing cases; it accepts mixtures
with skips and rejects missing or ambiguous summaries. The references passed
offline in isolated copies with 4 and 10 cases; the JavaScript target was
also verified. Other reporters and versions remain unverified.

**ES — Groovy (2026-11-23):** el borrado previo buscaba `Library*.groovy`
en todo `lib` y podía eliminar archivos propios. El scaffold en desarrollo
retira solo la pareja exacta generada por Gradle 9.6.1 cuando no hay otros
archivos o enlaces en `lib/src`, y conserva las demás variantes para revisión.
En un proyecto aislado, `./gradlew test --offline` informó `NO-SOURCE` y
devolvió éxito. `gradle_test.sh` rechaza ejecuciones sin XML con casos
aprobados; una respuesta `NO-SOURCE` de una tarea auxiliar no invalida otros
casos aprobados en los informes XML.

**EN — Groovy (2026-11-23):** the previous deletion searched all of `lib` for
`Library*.groovy` and could remove authored files. The development scaffold
removes only the exact Gradle 9.6.1 sample pair when no other files or links
exist in `lib/src`, preserving other variants for review. In an isolated
project, `./gradlew test --offline` reported `NO-SOURCE` and succeeded.
`gradle_test.sh` rejects runs without XML reports containing passing cases; an
auxiliary task reporting `NO-SOURCE` does not invalidate other passing XML tests.

**ES — Kotlin (2026-11-23):** el borrado previo recorría todo el módulo
buscando `Library*.kt`, por lo que también podía eliminar archivos propios.
Gradle 9.6.1 generó `lib/src` incluso con `--no-split-project`, como las dos
bases homologadas. El helper compartido con Groovy conserva archivos propios
y retira solo la pareja exacta sin otros archivos en `lib/src`. En el
laboratorio, `gradle test --offline` informó `NO-SOURCE` y devolvió éxito.
El runner compartido exige casos aprobados en XML y permite que una tarea
auxiliar reporte `NO-SOURCE`; otros layouts permanecen pendientes.

**EN — Kotlin (2026-11-23):** the previous deletion searched the entire module
for `Library*.kt` and could also remove authored files. Gradle 9.6.1 generated
`lib/src` even with `--no-split-project`, matching both homologated bases.
The helper shared with Groovy preserves authored files and removes only the
exact pair when `lib/src` has no other files. In the lab, `gradle test
--offline` reported `NO-SOURCE` and succeeded; `gradle_test.sh` now rejects
runs without passing XML cases while allowing `NO-SOURCE` in an auxiliary task.
Other layouts still need review.

**ES — Nim (2026-11-22):** Nimble 0.22.2 creó `src/{module}.nim`,
`src/{module}/submodule.nim` y `tests/test1.nim` de ejemplo. El scaffold
ahora retira solo las muestras exactas y añade la task `test` una sola vez.
El runner nuevo ejecuta las suites `.nim` directamente, rechaza ninguna suite
y cuenta casos aprobados. En un laboratorio aislado rechazó una aserción fallida
con código 1 y aceptó una suite aprobada. Nimble puede devolver código 0 con
fallos o sin tests, por lo que no se usa como único criterio.

**EN — Nim (2026-11-22):** Nimble 0.22.2 generated sample files
`src/{module}.nim`, `src/{module}/submodule.nim` and `tests/test1.nim`.
The scaffold now removes only exact samples and appends the `test` task once.
The new runner executes `.nim` suites directly, rejects missing suites and
counts passing cases. In an isolated lab it rejected a failed assertion with
exit 1 and accepted a passing suite. Nimble may exit 0 for failures or missing
tests, so it is not used as the sole criterion.

**ES — Scala (2026-11-22):** el scaffold sobrescribía la fuente en cada
ejecución y dejaba `build.sbt` y `build.properties` vacíos. Ahora crea
fuente, build, versión sbt e ignore solo si faltan; rechaza enlaces y pide
revisar archivos previos. Un scaffold aislado compiló con `sbt test` sin
casos y el comando anterior lo informó como verde. El comando en desarrollo
conserva la tarea y el informe nativos, y comprueba el resultado estructurado:
rechaza ejecuciones sin casos aprobados o con fallos. Se verificaron casos
aprobados, fallidos y omitidos y que no se ejecuten dos veces.

**EN — Scala (2026-11-22):** scaffold overwrote the source on every run and
left `build.sbt` and `build.properties` empty. It now creates missing source,
build, sbt version and ignore files, rejects symlinks and requests review of
existing files. An isolated scaffold compiled with `sbt test` and no cases,
which the previous command reported as green. The development command retains
the native task and report, checking structured results to reject failures and
runs with no passing cases. Passing, failing and ignored cases were verified,
as was single execution.

**ES — Swift (2026-11-22):** SwiftPM 6.3.3 generó una prueba `example`
sin aserciones; `swift test` la informó como un caso aprobado. Al retirar
solo ese ejemplo en un laboratorio aislado, `swift test` devolvió éxito
con cero tests tanto para XCTest como para Swift Testing. El scaffold en
desarrollo sustituye solo la muestra exacta y conserva las variantes propias.
El runner integrado `swift_test.sh` valida los resúmenes de XCTest y Swift
Testing, rechaza cero casos, omisiones y fallos. El informe xUnit se generó solo con `--parallel` y no
incluyó Swift Testing, por lo que no se adoptó como solución general.
La opción interna `--event-stream-output-path` registró eventos de Swift
Testing, pero no creó archivo en una ejecución solo XCTest. Con un test
omitido por framework, `swift test` devolvió éxito: XCTest contó un test
ejecutado y omitido, y Swift Testing informó un test aprobado en el resumen
aunque sus eventos indicaban `testSkipped`. No basta con contar tests del
resumen; también hay que distinguir omitidos y ejecuciones incompletas.
La regresión actual invoca `swift_test.sh` en un paquete nuevo sin `.build`;
el runner usa `swift test` normal para compilar checkouts limpios.

**EN — Swift (2026-11-22):** SwiftPM 6.3.3 generated an `example` test
without assertions; `swift test` reported it as a passing case. Removing only
that example in an isolated lab made `swift test` succeed with zero tests in
both XCTest and Swift Testing. The development scaffold replaces only the exact
sample and preserves authored variants. The integrated `swift_test.sh` validates
XCTest and Swift Testing summaries and rejects missing cases, skips and failures.
The xUnit report was generated only with `--parallel` and omitted Swift Testing,
so it was not adopted as a general solution.
The internal `--event-stream-output-path` option recorded Swift Testing events
but created no file in an XCTest-only run. With one skipped test per
framework, `swift test` returned success: XCTest counted one executed and
skipped test, and the Swift Testing summary reported one passing test even
though its events showed `testSkipped`. Summary counts alone are insufficient;
skips and incomplete runs must also be distinguished.
The regression now invokes `swift_test.sh` in a fresh package without `.build`;
the runner uses normal `swift test` so clean checkouts are compiled.

**ES — Swift scaffold (2026-11-23):** En un paquete temporal con una ruta que
contiene espacios, `glot new` generó la muestra exacta de SwiftPM 6.3.3 y
`glot scaffold` la sustituyó por los imports vacíos previstos. Desde un checkout
sin `.build`, `glot test` compiló el paquete y rechazó los cero casos de XCTest
y Swift Testing con código 4. La prueba nativa confirma que el `swift test`
vacío que sale en verde no se acepta como suite validada.

**EN — Swift scaffold (2026-11-23):** In a temporary package under a path
containing spaces, `glot new` generated the exact SwiftPM 6.3.3 sample and
`glot scaffold` replaced it with the intended empty imports. From a checkout
without `.build`, `glot test` compiled the package and rejected zero XCTest and
Swift Testing cases with exit code 4. The native test confirms that a green
zero-case `swift test` is not accepted as a validated suite.

**ES — Tcl (2026-11-22):** el scaffold crea un paquete cargable y su índice
si faltan, preserva archivos existentes y avisa de su revisión. El selector
anterior rechazaba las dos suites de `numbers` como ambiguas y Tcltest 2.5.11
devolvió 0 ante una aserción fallida. El comando en desarrollo ejecuta todas
las suites `.test` y comprueba los contadores en `cleanupTests`; rechaza
fallos, suites sin casos efectivos, casos sin finalizar y salidas anticipadas.
La revisión del scaffold encontró que el id canónico `unit_test` generaba
`unit_test.tcl` en la carpeta anidada `unit_test/calculator`. El helper ahora
deriva paquete y namespace del último segmento (`calculator`), conserva los
archivos existentes y pasa el test de carga. Las cinco bases de paquete
homologadas no tienen fuentes ni índices vacíos; los archivos previos vacíos
siguen requiriendo revisión antes de conservarlos.

**EN — Tcl (2026-11-22):** scaffold creates a loadable package and index when
missing, preserves existing files and announces their review. The previous
selector rejected the two `numbers` suites as ambiguous, and Tcltest 2.5.11
returned 0 for a failing assertion. The development command runs all `.test`
suites and checks the counters at `cleanupTests`; it rejects failures, suites
without effective cases, unfinished cases and early exits. The scaffold review
found that canonical id `unit_test` produced `unit_test.tcl` in the nested
`unit_test/calculator` directory. The helper now derives the package and
namespace from the leaf directory (`calculator`), preserves existing files and
passes the package-load check. The five homologated package bases contain no
empty sources or indexes; any pre-existing empty files still require review.

**ES — Scheme (2026-11-22):** el scaffold crea un módulo Guile cargable,
preserva los archivos existentes y excluye logs SRFI-64 si falta el ignore.
`glot test` rechaza como ambiguas las tres suites Guile de `numbers`; en
una prueba aislada SRFI-64 devolvió 0 tras una aserción fallida. Una prueba
con `test-runner-simple` permite consultar sus contadores: el comando en
desarrollo ejecuta todas las suites Guile y rechaza fallos, suites sin casos,
grupos incompletos y salidas anticipadas. Verificado con las tres suites
de `numbers`.

**EN — Scheme (2026-11-22):** scaffold creates a loadable Guile module,
preserves existing files and excludes SRFI-64 logs when the ignore file is
missing. `glot test` rejects the three `numbers` Guile suites as ambiguous;
an isolated failing SRFI-64 assertion returned 0. The development command uses
`test-runner-simple` counters, runs every Guile suite and rejects failures,
empty suites, incomplete groups and early exits. Verified with the three
`numbers` suites.

**ES — PureScript, reportado el 2026-11-17:** el autor señala renombrado y
generación/actualización incompletos tanto en `glot scaffold` como en su
delegate, con archivos sobrantes. El catálogo anterior solo declaraba
`mkdir -p src test && touch .gitignore`, sin nota de completado. En el módulo
activo existen `src/Main.purs`, el módulo avanzado y el runner con su suite;
`src/Main.purs` también existe en la base homologada, por lo que su presencia
por sí sola no prueba que deba borrarse. Identificar con el autor y las
convenciones vigentes qué restos y renombres concretos corresponden antes de
eliminarlos; no sobrescribir el trabajo activo.

**EN — PureScript, reported 2026-11-17:** the author reports incomplete
renaming and file creation/updates in both scaffold and its delegate, with
leftover files. The previous catalog only created directories and ensured
`.gitignore`, without a handoff note. The homologated base also contains
`src/Main.purs`, so its presence alone does not justify deletion. Identify
the actual unwanted files and renames before removing anything.

**ES:** Avance: medido `spago init` 1.0.4 sin red, `scaffold` crea el módulo
PascalCase y un runner mínimo, retira o sustituye únicamente las muestras
idénticas a esa salida y conserva contenido diferente. El manifiesto de
`test-unit` y la comprobación de otras versiones quedan pendientes.

**EN:** Progress: after observing `spago init` 1.0.4 offline, scaffold creates
the PascalCase module and a minimal runner, removes/replaces only exact
matching samples, and preserves other content. The `test-unit` manifest and
other generator versions remain to be checked.
The initialization guide names `spago install --test-deps test-unit` as a
manual, optional step; its dependency-warning gate is handled with Spago's
library-warning censor, without suppressing project warnings.

**ES — Investigación (2026-11-22):** `spago install --offline --test-deps
test-unit` añadió la dependencia al manifiesto y actualizó el lockfile en un
proyecto aislado. Con PureScript 0.15.16, Spago 1.0.4 y `test-unit` 17.0.0,
una compilación limpia con `spago test --offline --strict` terminó con código
0, pero informó 15 warnings de la dependencia y 0 de los fuentes del proyecto.
La regla del encargo exige ausencia de warnings: queda por resolver cómo
conciliarla con esta dependencia antes de automatizar su incorporación.

**EN — Investigation (2026-11-22):** offline `spago install --test-deps
test-unit` updated the manifest and lockfile in an isolated project. With
PureScript 0.15.16, Spago 1.0.4 and `test-unit` 17.0.0, a clean strict test
exited 0 but reported 15 dependency warnings and 0 project warnings. The
warning-free gate still needs resolution before automating this dependency.
The command is documented as an optional manual step, not an accepted 4a result.

**ES — Confirmación (2026-11-24):** una compilación limpia aislada con las
mismas versiones confirmó `Warnings: Src 0, Lib 15, All 15`; los avisos
proceden de `test-unit`. `--strict` falla ante warnings de proyecto pero no los
oculta en dependencias. Spago 1.0.4 admite
`workspace.buildOpts.censorLibraryWarnings: all`: en una copia aislada de la
base, con esa opción el test compiló y terminó con `Warnings 0 0/15 0/15`,
`Errors 0 0 0` y 5 casos aprobados. Se actualizó la receta manual; no se edita
el submódulo ni se silencian warnings propios. El runner integrado acepta ese
resumen cuando los contadores visibles son cero y rechaza resúmenes no nulos,
ausentes o inconsistentes.

**EN — Confirmation (2026-11-24):** an isolated clean build with the same
versions confirmed `Warnings: Src 0, Lib 15, All 15`, all from `test-unit`.
`--strict` fails on project warnings but does not censor dependency warnings.
Spago 1.0.4 supports `workspace.buildOpts.censorLibraryWarnings: all`: in an
isolated base copy this produced `Warnings 0 0/15 0/15`, `Errors 0 0 0` and 5
passing cases. The manual recipe is updated; no submodule is edited and project
warnings are not hidden. The integrated runner accepts this summary only with
zero visible counts and rejects nonzero, missing or inconsistent summaries.

**ES — Runner vacío:** con Spago 1.0.4 y PureScript 0.15.16, `spago test
--offline --strict` terminó con éxito y cero warnings al ejecutar el runner
mínimo sin casos. Intentos de hacer fallar ese runner con `Effect.Exception`
y `Partial.Unsafe` no compilaron con las dependencias del proyecto nativo.
Se integró `purescript_test.sh`: suma `All N tests passed!` de todas las suites,
rechaza cero casos y propaga fallos o resultados sin resumen.

**EN — Empty runner:** with Spago 1.0.4 and PureScript 0.15.16, `spago test
--offline --strict` succeeded with zero warnings when running the case-free
minimal runner. Attempts to fail it using `Effect.Exception` and
`Partial.Unsafe` did not compile with the native project's dependencies.
The false green is guarded by `purescript_test.sh`: it sums `All N tests passed!`
across suites and rejects zero cases or runs with missing summaries.

- **ES — V (2026-11-22):** `v init --lib` creó `fixture.v`, `tests/` y
`v.mod` con `0.0.0`; conservó el layout nativo y produjo un test aprobado.
`v test .` devolvió éxito con `0 total` al vaciar `tests/`. El runner
`v_test.sh` ahora exige al menos un caso aprobado en el resumen.

- **EN — V (2026-11-22):** `v init --lib` created `fixture.v`, `tests/` and
`v.mod` at `0.0.0`; it preserved the native layout and produced a passing test.
`v test .` succeeded with `0 total` after `tests/` was emptied.
`v_test.sh` now requires at least one passing case in the summary.

**ES — TypeScript (2026-11-22):** el scaffold retiró `--passWithNoTests`
porque permitía verdes vacíos. `typescript_test.sh` exige el informe JSON de
Jest y rechaza cero casos, omitidos y fallos. La medición temporal aprobó,
rechazó vacío y rechazó fallo.

**EN — TypeScript (2026-11-22):** the scaffold removed `--passWithNoTests`
because it allowed empty green runs. `typescript_test.sh` requires Jest JSON
and rejects zero cases, skipped tests and failures. Temporary measurements
passed for a green suite and rejected empty and failing suites.

**ES — JavaScript (2026-11-22):** reutiliza el runner Jest JSON de TypeScript,
rechazando ejecuciones vacías, omitidas y fallidas.

**EN — JavaScript (2026-11-22):** reuses the TypeScript Jest JSON runner,
rejecting empty, skipped and failing runs.

**ES — Go (2026-11-24):** `go mod init` y scaffold dejan `src/` y `tests/`
vacíos. Con Go 1.26.5, `go test ./...` devolvió código 1 sin paquetes;
con un archivo fuente y sin tests devolvió 0, y también devolvió 0 con un
único test omitido. La secuencia protege ambos directorios frente a enlaces y
tipos inesperados. `glot test` usa ahora `go_test_runner.go`: ejecuta Go una
sola vez, sin caché, muestra su salida y rechaza ejecuciones sin pruebas finales
aprobadas o con errores; informa las omitidas y acepta mezclas. Se verificaron
los casos vacío, omitido, mixto y fallido, y copias de las dos bases
homologadas. La cuenta excluye padres con subpruebas, pues Go puede marcarlos
como aprobados aunque todas sus subpruebas se hayan omitido.

**EN — Go (2026-11-24):** `go mod init` and scaffold leave empty `src/` and
`tests/` directories. With Go 1.26.5, `go test ./...` returned exit 1 with no
packages; it returned 0 with a source file and no tests, and also with a
single skipped test. The sequence guards both directories against symlinks
and unexpected types. `glot test` now uses `go_test_runner.go`: it runs Go
once without caching, displays its output and rejects executions without
passing leaf tests or with errors; it reports skips and accepts mixed results.
Empty, skipped, mixed and failing cases and isolated copies of both homologated
bases were verified. The count excludes parents with subtests, since Go can
mark a parent passed when all its subtests were skipped.

- La salida de Spago 1.0.4 y el layout homologado ya se verificaron. El
  scaffold automatiza los nombres y el runner solo para muestras reconocidas,
  conserva archivos diferentes y anuncia lo que queda para el delegate.
  Siguen pendientes otras versiones del generador y la identificación con el
  autor de archivos sobrantes en módulos activos.
  / Spago 1.0.4 output and the homologated layout are verified. The scaffold
  handles names and runner only for recognized samples, preserves other files
  and hands off remaining work. Other generator versions and identifying
  unwanted files in active modules with the author remain pending.
- Las regresiones de `glot_test.sh` cubren creación de nombres y runner,
  retirada de muestras exactas, conservación de archivos propios, reruns,
  `--dry-run`, symlinks y manifiesto ausente; el harness completo pasó.
  / `glot_test.sh` regressions cover module and runner creation, exact sample
  removal, authored-file preservation, reruns, `--dry-run`, symlinks and a
  missing manifest; the full harness passed.

### Fix pendiente: helpers declarados en los builds / Pending fix: helpers declared in build targets

**ES:** Reportado el 2026-11-14 tras un bloqueo de validación en Haskell:
GHC advirtió `-Wmissing-home-modules` porque el módulo de pruebas
`DataStructuresAdvancedSpec`, importado por `RunTests.hs`, no estaba
declarado en `other-modules` del test-suite Cabal. El patrón correcto está
en la base `data_structures_basics`; el archivo de trabajo adjunto ya muestra
la declaración explícita. El problema no es exclusivo de Haskell: los módulos
futuros pueden separar helpers de producción o de tests, y cada lenguaje
resuelve de forma distinta qué archivos pertenecen a cada target.

**EN:** Reported on 2026-11-14 after a Haskell validation block: GHC emitted
`-Wmissing-home-modules` because the test module imported by `RunTests.hs`
was missing from the Cabal test-suite's `other-modules`. The homologated
`data_structures_basics` package has the required pattern; the attached
working Cabal file now includes the declaration. This generalizes to future
modules with production or test helpers because build systems differ in how
they assign source files to targets.

**ES — Investigación (2026-11-22):** con Cabal 3.16.1.0, `cabal init
--lib --tests` genera el test-suite y `test/Main.hs`, pero deja
`other-modules` sin declarar. Incluso con `--main-is=RunTests.hs` conservó
`Main.hs` en la prueba aislada. Por tanto, añadir `--tests` no resuelve la
sincronización de helpers ni reproduce por sí solo el runner homologado.

**EN — Investigation (2026-11-22):** Cabal 3.16.1.0 `init --lib --tests`
generates a test suite and `test/Main.hs`, but leaves `other-modules`
undeclared. Even `--main-is=RunTests.hs` retained `Main.hs` in the isolated
test. Adding `--tests` alone therefore does not synchronize helpers or
reproduce the homologated runner.

**ES — Andamiaje inicial:** `new` usa ahora `cabal init --lib --tests`, que
genera también el test-suite y `test/Main.hs`. Con la fuente vacía de `lib/`
presente, `cabal test .:tests --offline
--ghc-options=-Werror=missing-home-modules` compiló y ejecutó ese runner en un
laboratorio aislado. El mensaje «Test suite not yet implemented» confirma que
es solo un punto de partida: no aporta casos y los helpers que agregue el
sprint al test-suite siguen requiriendo declaración explícita en
`other-modules`.

**EN — Initial scaffold:** `new` now uses `cabal init --lib --tests`, which
also generates the test suite and `test/Main.hs`. With the empty `lib/` source
present, `cabal test .:tests --offline
--ghc-options=-Werror=missing-home-modules` compiled and ran this placeholder
in an isolated lab. Its “Test suite not yet implemented” message confirms it
is only a starting point: it adds no cases, and helper modules added to the
test suite still require explicit `other-modules` declarations.

**ES — Adaptación Hspec:** `Main.hs` no conecta Hspec. En una copia
aislada se configuró Hspec solo para el test-suite y se verificó un runner
`RunTests.hs`: cero ejemplos devolvieron éxito; un caso aprobado pasó y uno
fallido devolvió error. `scaffold` adapta el test-suite y runner nativos de Cabal
3.16.1.0 solo cuando coinciden con la plantilla reconocida; otros manifiestos
y runners se conservan para revisión. La guía y el encargo explican el proceso.
Con Cabal 3.16.1.0, `--dependency=hspec` modifica también las dependencias de
la biblioteca y reemplaza `base`, por lo que no se usa como atajo.

**EN — Hspec adaptation:** `Main.hs` does not connect Hspec. An
isolated test-only Hspec configuration and `RunTests.hs` runner returned
success for zero examples, passed one passing case, and failed one failing
case. `scaffold` adapts the recognized Cabal 3.16.1.0 test-suite and runner;
other manifests and runners are preserved for review. The guide and request
describe the process. Cabal 3.16.1.0
`--dependency=hspec` also changes library dependencies and replaces `base`,
so it is not used as a shortcut.

**ES — Protección parcial:** `glot test` para Haskell trata
`missing-home-modules` como error, sin editar el manifiesto. En un proyecto
aislado detectó un helper de producción y otro de pruebas no declarados;
ambas bases homologadas pasaron en copias aisladas. Esto no sincroniza
manifiestos ni detecta archivos que no formen parte de los targets compilados;
los criterios siguientes siguen pendientes.

**EN — Partial safeguard:** Haskell `glot test` treats
`missing-home-modules` as an error without editing the manifest. In an isolated
project it detected undeclared production and test helpers; both homologated
bases passed in isolated copies. It does not synchronize manifests or detect
files outside compiled targets; the criteria below remain pending.

**ES — Verificación adicional:** en un laboratorio aislado, `cabal check` no
detectó los helpers importados omitidos. Con la opción estricta, la compilación
detectó primero el helper de biblioteca y después el de pruebas; al declararlos,
la suite pasó aun con un archivo de pruebas desconectado. Los encargos de
contrato y suite incluyen una comprobación provisional de declaraciones y
conexión. No sustituye la sincronización automática ni cierra este fix.

**EN — Additional verification:** in an isolated lab, `cabal check` did not
detect missing declarations for imported helpers. Strict compilation detected
first the library helper and then the test helper; after declaring them, the
suite passed despite a disconnected test file. The contract and suite requests
now include a provisional declaration and connection check. This does not
replace automatic synchronization or close this fix.

**ES — Punto de integración:** `contract_stub` y `suite` pueden escribirse
fuera de `glot`; `prompt` solo imprime el encargo y `ask` retorna tras el
delegado. Por tanto, el tooling no observa automáticamente cada archivo nuevo
en ambas vías. En un laboratorio con GHC 9.10.3, el diagnóstico JSON de
`missing-home-modules` proporcionó el código 32850, pero los nombres y el
identificador de unidad seguían dentro del texto del mensaje, no como campos
estructurados. Esto no resuelve la edición segura de targets, condiciones ni
la conexión de grupos desconectados.

**EN — Integration point:** `contract_stub` and `suite` can be written
outside `glot`; `prompt` only prints the request and `ask` returns after the
delegate. Tooling therefore cannot automatically observe each new file in
both workflows. In a GHC 9.10.3 lab, the JSON `missing-home-modules`
diagnostic provided code 32850, but module names and the unit identifier
remained embedded in message text rather than structured fields. This does not
solve safe target and conditional edits or connect disconnected groups.

**ES — Sincronización explícita parcial:** `glot sync-build` recibe el target
`library` o `test` y el nombre de un módulo interno existente. Para la plantilla
reconocida de Cabal 3.16.1.0, actualiza `other-modules`; `-n` muestra el diff
y repetirlo no duplica la declaración. No infiere pertenencia, exports ni
conexión al runner y rechaza sin modificar configuraciones distintas. Un
laboratorio compiló con `missing-home-modules` como error y ejecutó un ejemplo
Hspec con helpers de producción y pruebas declarados por el helper. Los
demás manifiestos y lenguajes siguen pendientes.

**EN — Partial explicit synchronization:** `glot sync-build` takes a `library`
or `test` target and an existing internal module name. For the recognized
Cabal 3.16.1.0 template, it updates `other-modules`; `-n` previews the diff and
reruns do not duplicate declarations. It does not infer membership, exports
or runner connections, and rejects other configurations without editing them.
A lab compiled with `missing-home-modules` as an error and ran an Hspec example
with production and test helpers declared by the helper. Other manifests and
languages remain open.

**ES — Paquete sin suites:** Cabal 3.16 devolvió éxito con `cabal test`
cuando el paquete no declaraba ninguna suite. El selector `.:tests` rechaza
ese caso y conserva el alcance del paquete actual, también en el workspace
multiproyecto probado. El selector por sí solo no demuestra que una suite
existente ejecute casos.
En una repetición rápida de la regresión, GHC recompiló la suite modificada
sin mostrar reenlace y ejecutó el binario anterior; otra repetición pasó.
La prueba separa las modificaciones dos segundos. La posible interacción
con marcas de tiempo requiere investigación antes de garantizar reruns rápidos:
en otro laboratorio, ocho cambios alternos rápidos sí provocaron el reenlace
y devolvieron los resultados esperados, sin reproducir el incidente.

**EN — Package without suites:** Cabal 3.16 returned success from `cabal test`
when the package declared no suites. The `.:tests` selector rejects that case
and retains the current-package scope, including in the multi-package workspace
tested. The selector alone does not prove that an existing suite executes cases.
In one fast regression rerun, GHC recompiled the modified suite without
reporting a relink and ran the previous binary; another rerun passed. The test
separates edits by two seconds. A possible timestamp interaction needs further
investigation before rapid reruns can be considered reliable: in a separate
lab, eight rapid alternating edits did relink and returned the expected
results, without reproducing the incident.
In a second isolated package, twelve rapid alternating edits to an imported
test helper also relinked and produced the expected pass/fail results. This
does not identify the original cause or guarantee all rapid reruns.

**ES:** En un segundo paquete aislado, doce cambios rápidos alternos a un
helper de pruebas importado también reenlazaron y devolvieron los resultados
esperados. Esto no identifica la causa original ni garantiza todos los reruns.

**ES — Resúmenes Hspec:** `haskell_test.sh` conserva el selector y
`-Werror=missing-home-modules`, ejecuta las suites secuencialmente y exige en
cada una un resumen Hspec con ejemplos y sin fallos ni pendientes. Rechaza
resúmenes ausentes o ambiguos y no reconoce otros runners por defecto. En
copias aisladas, las bases `data_structures_basics` y `numbers` pasaron con
51 y 33 ejemplos; un proyecto con dos suites rechazó la segunda vacía y pasó
cuando ambas tuvieron casos. La sincronización automática de helpers queda
como `sync-build` explícito y limitado a configuraciones reconocidas. Una
prueba nativa aislada mostró que `cabal clean` desde un paquete elimina el
build compartido de un workspace. El runner usa ahora un `--builddir` temporal
nuevo, sin limpiar el del usuario; esto recompila en cada ejecución. En una
copia de la base pasó, rechazó una suite alterada y volvió a pasar; en un
workspace de dos paquetes ejecutó solo el actual y conservó el build compartido.
Estas pruebas no identifican la causa original del incidente de marcas de tiempo.

**EN — Hspec summaries:** `haskell_test.sh` retains the selector and
`-Werror=missing-home-modules`, runs suites sequentially and requires each
Hspec summary to report examples with no failures or pending cases. Missing
or ambiguous summaries and other runners are rejected. In isolated copies,
`data_structures_basics` and `numbers` passed with 51 and 33 examples; a
two-suite project rejected its empty second suite and passed with both filled.
Automatic helper synchronization remains an explicit command, and unrelated
manifests remain outside it. An isolated native check showed that `cabal clean`
from one package removes a workspace's shared build. The runner now uses a
fresh temporary `--builddir`, without cleaning the user's build; this rebuilds
on each run. A copied reference passed, rejected an altered suite and passed
again; in a two-package workspace only the current package ran and the shared
build was preserved. These checks do not identify the original timestamp issue.

Criterios para una versión posterior / Later-version acceptance criteria:

- Revisar los lenguajes y generadores donde los archivos de un target deben
  declararse explícitamente: módulos de producción, módulos de test y helpers
  importados. Mantener sincronizados imports, source roots y manifiestos
  (`other-modules` en Cabal, u otros mecanismos nativos equivalentes); no
  asumir que encontrar el archivo basta para compilarlo.
  / Audit languages whose build targets require explicit source/module
  declarations; keep imports, source roots and native manifests synchronized.
- Aplicar la regla en el paso que crea o incorpora el helper (scaffold,
  contrato/esqueletos o suite, según el flujo); no depender de que el autor
  descubra una advertencia después ni de pedir al delegate que haga cambios
  mecánicos que conoce el tooling.
  / Apply the rule at the workflow step that introduces the helper, rather
  than leaving deterministic manifest edits to the author or delegate.
- Agregar pruebas representativas con al menos un helper importado por un
  test y uno por código de producción en los lenguajes aplicables. Ejecutar
  build/test con las advertencias del proyecto habilitadas y exigir cero
  diagnósticos de módulos locales omitidos; comprobar también reruns y que no
  se borren helpers propios.
  / Add representative production/test helper cases, validate with project
  warnings enabled, and cover reruns and preservation of authored helpers.

**ES:** `glot` convierte el ciclo de trabajo de un módulo —**situar, crear, ejecutar, delegar, cerrar y publicar**— en comandos reproducibles, y deja la evidencia en el repositorio.

**EN:** `glot` turns the per-module work cycle —**locate, create, run, delegate, close and publish**— into reproducible commands, and leaves the evidence in the repository.

| Responsabilidad / Responsibility | Detalle / Detail |
|---|---|
| Resolver catálogo y estado | Lenguaje, fase, módulo, rama y especificación del trabajo en curso |
| Preparar el entorno | Directorio del módulo, rama de trabajo y, desde L9, la toolchain esperada |
| Ejecutar y verificar | Comandos nativos del lenguaje desde cualquier directorio, leyendo el estado |
| Preparar los encargos de IA | Arma el encargo para el agente con las plantillas versionadas de [`glot/prompts/`](../prompts/); no lo ejecuta por su cuenta |
| Registrar la evidencia | Salidas reales, checklist de cierre, roadmap y puntero del submódulo |

**No-objetivos / Non-goals:** no es un módulo del roadmap ni toca `.gitmodules` o los contadores `X/50`; no escribe documentación (la encarga y la valida); no sustituye al agente de VS Code; no publica nada que no se le pida explícitamente; no instala toolchains antes de L9; no es un gestor de proyectos.

---

## 📐 Criterios de orden / Ordering rules

1. **Primero leer, después mutar.** Los verbos que solo consultan llegan antes que los que escriben.
2. **El autocompletado acompaña al catálogo**, no llega al final: los datos (`.gitmodules`, el bloque de contadores de `docs/ROADMAP.md`, la guía de inicialización y `data/languages.tsv`) son lo que el autocompletado necesita. El catálogo de datos no sustituye a la guía: la guía manda y el harness comprueba que los dos no se separan.
3. **Todo verbo que muta trae `-n/--dry-run` desde el día uno** y nunca pregunta: el dato llega por argumento o por stdin.
4. **La capa de shell entra con la instalación.** `glot` se **ejecuta** hasta la v1.0.0; la función cargable con `source` (la única forma de que `use` pueda hacer `cd`) llega con `install`, que es quien toca `.bashrc`.
5. **Ninguna versión existe sin un paso del sprint detrás.** Cada capa cubre pasos concretos de [`SPRINT.md`](SPRINT.md).
6. **Puerta de entrada al archivo.** Ninguna versión se empieza a implementar sin el snapshot de la anterior en `versions/`; si falta, se copia `glot.sh` con el sufijo de su versión y solo después se reanuda la implementación.

---

## 🗂️ Capas / Layers

| Capa | Qué es / What it is | Versión / Version |
|:----:|---------------------|:-----------------:|
| L0 | Contrato de verbos y dispatcher | 0.3.0 ✅ |
| L1 | Almacén de estado clave/valor | 0.4.0 ✅ |
| L2 | Asignación: situar el trabajo (`use`) | 0.5.0 ✅ |
| L2.5 | Catálogo (`langs`, `modules`, `progress`), comandos nativos y autocompletado | 0.6.0 ✅ |
| L3 | Ejecución: `test` y `verify` | 0.7.0 ✅ |
| L4 | Delegación: `prompt` (encargos de IA) y `ask` (envío al delegado) | 0.8.0 ✅ |
| L5 | Creación y registro: `new`, `save` | 0.9.0 ✅ |
| L6 | Evidencia y cierre: `evidence`, `close`, `validate` | 0.10.0 ✅ |
| L6.5 | Perfiles de modelo por encargo: `model:` en cada plantilla y catálogo de perfiles con los modelos de Copilot | 0.11.0 ✅ |
| L7 | Higiene y punteros: `status`, `pointer`, `clean` | 0.12.0 ✅ |
| L8 | Instalación: `install`, función cargable, `doctor` completo | 1.0.0 ✅ |
| L9 | Instalación de toolchains por lenguaje (`mise`, `nvm`, `pyenv`): **instalar**, no comprobar (la comprobación entra en el `doctor` completo de la v1.0.0) | después |

---

## 🗓️ Versiones / Versions

| Versión | Capa | Pasos del sprint | Añade | Por qué ahí / Why there |
|---------|:----:|:----------------:|-------|-------------------------|
| 0.4.0 | L1 | — | `set`, `get`, `unset`, `list`, `path` en XDG | Cimiento que consumen `use`, `test` y el progreso |
| 0.5.0 | L2 | 2–3 | `use <lenguaje> <fase>/<módulo> [tipo]`: valida contra `.gitmodules` y sitúa el trabajo según cuatro estados (nuevo, en curso, reanudar, cerrado): activa o crea la rama desde `main`, la publica con upstream, crea la carpeta si falta y no toca nada cuando hay trabajo sin confirmar. Guarda el estado e imprime la ruta | Es el paso que sitúa el trabajo; el `cd` real que lo completa llega con la capa cargable |
| 0.6.0 | L2.5 | apoyo a todos | `langs`, `modules`, `progress` y `completion`: el **conversor de nombres** (id canónico → documento, rama, commit y carpeta), los comandos nativos por lenguaje en `data/languages.tsv` y el autocompletado de bash y zsh con completado dinámico | Los datos ya existen; el autocompletado los necesita, y `use` deja de depender de un heurístico de nombres |
| 0.7.0 | L3 | 5–7 | `test` (suite del módulo asignado, con el comando nativo del lenguaje) y `verify` (sintaxis/formato), desde cualquier directorio, con el código `4` de verificación fallida y los marcadores `{modulo}`/`{Modulo}`/`{suite}` resueltos contra el módulo real | Primer consumo real del catálogo y del estado; la tabla de comandos se corrige contra los módulos ya homologados
| 0.8.0 | L4 | 4–8 | `prompt`/`ask`: arma el encargo para el agente con las plantillas **versionadas** de `scripts/prompts/`, con el estado del sprint expandido y `GLOT_DELEGATE` como estrategia enchufable | **Solo imprime texto** (o lo envía): no muta nada, así que va antes que la capa que sí muta |
| 0.9.0 | L5 | 4 | `new` (un verbo, dos modos: ejecuta el inicializador o construye el esqueleto manual, y normaliza lo que el inicializador deja) y `save` (commit guiado desde el catálogo de commits); tabla de inicialización ampliada con tipo/comando/normalización y el encargo `suite` separado de `scaffold` | Reutiliza catálogo y estado; elimina el andamiaje y el commit manual repetidos. Lo que exige leer la especificación (runners de ejemplo, nombres predefinidos) sigue siendo del agente |
| 0.10.0 | L6 | 7–8 | `evidence` (salidas reales), `close` (checklist + roadmap) y `validate` (validador automático con Copilot CLI) | El cierre documental requiere validación: la ejecuta el agente, el script la encarga y la comprueba |
| 0.11.0 | L6.5 | 4–8 | **Perfiles de modelo por encargo**: `model:` en el frontmatter de cada plantilla y un catálogo de perfiles **con los modelos que ofrece Copilot** —uno económico con esfuerzo bajo para validar y documentar, y el más capaz para implementar—, con tope de créditos por corrida | La delegación y la validación ya existen; el modelo es la palanca de calidad y de coste, y va después de tenerlas |
| 0.12.0 | L7 | 1, 8 | `status` (submódulos, ramas, punteros), `pointer` (actualiza el puntero del submódulo en el monorepo) y `clean` de artefactos con `submodule sync`, que es **apoyo a los pasos 5–6** y no un paso por sí mismo | Ops diaria; primero solo lectura, las mutaciones con `-n` |
| 1.0.0 | L8 | todos | `install`/`uninstall` (copia estable, `.bashrc` + completions), **capa cargable** (`use` hace el `cd` real), estado **por raíz**, `doctor` completo (instalación, shells, toolchains) y encargos con `sources:` | 1.0 = objetivo original cumplido |
| 1.1.0 | deuda A | 4a–4c | La **secuencia de inicialización** como dato ([`data/init_sequences.tsv`](../data/init_sequences.tsv)) y en `new`; el **contrato** con paso propio (`4b`) y encargo versionado, con la suite desplazada a `4c`; `install.meta` con la huella de `data/`, `prompts/` y `completions/`, e `install_data` en `doctor`; el verbo desconocido sugiere `glot prompt <encargo>` | **No abre capa**: cierra el **bloque A** de la deuda declarada, que es lo que impedía cerrar un sprint o hacía que `doctor`/`new` informaran mal |
| 1.2.0 | deuda B | 4a–4c | **Los dos delegados de `ask`**: `GLOT_DELEGATE_COP` (Copilot CLI) y `GLOT_DELEGATE_AGY` (Antigravity CLI) elegibles con `--delegate`, los marcadores `{root}`/`{module_dir}` dentro de la orden, `GLOT_ROOT`/`GLOT_MODULE_DIR` exportados al delegado y las dos líneas que `install` imprime para el rc del autor | **No abre capa**: primera entrega del bloque B; quita las dos entradas que impedían usar el ciclo con un delegado real y el resto pasa a la v1.3.0 |
| 1.3.0 | deuda B (resto) | 4a, 4c, 4d, 6, 8 | **Las correcciones del paso 4 y el resto del bloque B que se pudo medir**: el **runner** es del `4a` y la suite no lo crea; el **completado** se imprime en un bloque final y el dato se valida (8 columnas, órdenes contiguos, columna 8 nunca vacía); los **flags globales** valen en cualquier posición; el **paso de corrección** `4d` exige la causa en el commit; `pointer` prepara el gitlink **en la rama activa**; y `close` deja de pegar la marca al id (el bug que hacía desaparecer un módulo del catálogo). **Se cerró antes de tiempo**, con lo medible hecho | **No abre capa**: paga la deuda que hizo tropezar el primer sprint del roadmap; lo que no se pudo medir aquí pasa a la v1.4.0 | ✅ cerrada |
| 1.4.0 | deuda B (resto) | 6, 8 | **El cierre del bloque B:** el **alcance real de `verify`** (*lint* idiomático, con el SAST fuera), la **deriva repo→copia** medida en sus **dos orillas**, el **`cd` en tubería**, la **política de CI** por submódulo, las filas **medibles** de `toolchains.tsv` (`ada`, `common-lisp`, `rexx`, `scala`; `rescript` es excepción declarada), la **tabla de módulos** como vista manual sin contador y la **`suite` sin falso positivo** | **No abre capa**: termina el bloque B (17 de 17 entradas pagadas) | ✅ cerrada |
| 1.4.1 | fix de la 1.4.0 | 6 | **El remedio del delegado en `ask`**: sin delegado imprime las **dos líneas de invocación verificada** —y con `--delegate`, solo la que falta—, y `help ask` las trae, en vez de dejar al autor con el nombre de la variable | **No abre capa**: fix sobre una versión cerrada; cierra como **parche** por la regla de `fix`/`refactor`, con la rama `fix/repo/glot-v1.4.0` | ✅ cerrada |
| 1.4.2 | fix de la 1.4.1 | 6 | **El delegado en el autocompletado**: `glot ask <TAB>` ofrece `--delegate` y sus dos valores (y con `--delegate=` filtra el valor pegado), el posicional no se desplaza aunque la opción vaya delante, y el guion de zsh deja de compartir rama con `prompt` | **No abre capa**: fix sobre una versión cerrada; cierra como **parche**, con la rama `fix/repo/glot-v1.4.1` | ✅ cerrada |
| 1.5.0 | deuda C (medida el 2026-09-27) y el ciclo (medido el 2026-09-28) | 4b, 4d, 7, 8, 9, 10 | **El contrato se encarga como `contract_stub`** —el paso `4b` entrega el contrato **y los esqueletos** de todas sus operaciones, para que el `4c` compile y enlace aunque el cuerpo sea del paso 5, con el encargo renombrado—, **el paso de corrección alineado con el resto del CLI** (`--cause`, con `--causa` como alias) y **el ciclo dice lo que le toca al autor**: el bloque de integración del submódulo al confirmar el paso 7 u 8, `pointer` que frena si la rama del sprint tiene commits que el `main` del submódulo no tiene y `close` que exige el gitlink al commit integrado | **No abre capa**: paga las dos entradas que midió el sprint de `c` + `data_structures_basics` y las cuatro del recorrido del ciclo en el laboratorio | ✅ cerrada |
| 1.6.0 | el retrabajo del ciclo, el modelo por rol y los roles | 4a–4d, 5b, 5c, 9, 10 | **El retrabajo se reparte por momento** —`4d correct` (artefacto `4a`/`4b`/`4c` anterior a la implementación), `5b fix` (defecto de comportamiento del paso 5) y `5c refactor` (forma sin cambio observable), los tres con la **causa obligatoria** en el cuerpo del commit y tomada de `--cause` o de la clave de estado que deja el encargo—, **el modelo se elige por rol** y viaja también al delegado de AGY (séptima columna de [`data/models.tsv`](../data/models.tsv), con `--model`/`--effort` como override de una corrida), el **cierre** tiene su verbo (`finish`: `pointer` + `save 9` y `close` + `save 10`, en la rama activa), el alcance de los encargos documentales queda repartido (`docs-module` → Nivel 3, `docs-language` → Niveles 1 y 2) y las **plantillas solo mandan versionadas** | **No abre capa**: cierra el retrabajo del ciclo, elige el modelo por rol y documenta los roles del monorepo ([`docs/AGENT_ROLES.md`](../../docs/AGENT_ROLES.md)) | ✅ cerrada |
| 1.6.1 | fix de la 1.6.0 | 4a, 6 | **La línea del delegado de AGY que el repositorio publica usa `--model`** —el binario **no** define `-m`: medido, `agy -m` responde `flags provided but not defined: -m`, mientras `-model`/`--model` funcionan— y lleva el marcador `{model}` en vez de un id fijo, para que el modelo lo elija el perfil; y se paga **la deuda de `common-lisp`**: la secuencia pasa a `cl-project` y el andamiaje se homologa con las seis correcciones medidas | **No abre capa**: fix sobre la 1.6.0; con la regla nueva la rama `fix/repo/glot-v1.6.1` ya lleva el número de la entrega que cierra | ✅ cerrada |
| 1.6.2 | fix de la 1.6.1 | 1, 4a, 7, 8, 9, 10 | **El ciclo te lleva donde toca**: `use` deja en la **carpeta de la fase**, `new` en la **del módulo** y `save 7`/`8` en la **raíz del lenguaje** —la carpeta del módulo no existe en el `main` del submódulo, así que integrar desde ahí dejaba un directorio sin contenido—; y el listado de `save` ofrece los **once** pasos, también los del monorepo (**9** y **10**), que es lo que alimenta su autocompletado; el **modelo del delegado de AGY** se puede fijar **por sprint** con `glot set model <id>` (clave de estado `model`), porque su CLI no expone los límites de horas o de cuota; **`glot finish` limpia el estado del sprint** al cerrar (salvo `model`), para no seguir trabajando sobre una rama y un directorio finalizados, así que el siguiente sprint empieza por `glot use`; el **autocompletado y la ayuda ofrecen las nueve claves reservadas** —faltaban `target`, `cause` y `model`—; y `install` deja de fallar con un `cp` sobre sí mismo cuando se lanza desde la **copia instalada**, diciendo que hay que lanzarlo desde el clon | **No abre capa**: fix sobre la 1.6.1; la rama `fix/repo/glot-v1.6.2` ya lleva el número de la entrega que cierra | ✅ cerrada |
| 1.6.3 | fix de la 1.6.2 | 4a, 4b, 4c, 5, 7, 8 | **El encargo deja de gastar créditos en rutas que no existen**: manda **rutas absolutas** —`root`, `spec`, `module_dir` y las citas de la plantilla relativas a la raíz del monorepo (`AGENTS.md`, `docs/…`, `scripts/…`, `{lenguaje}/…`)—, porque el delegado las resolvía contra el submódulo y buscaba `{lenguaje}/docs/…`; y el **autocompletado aprende los verbos que faltaban**: `set` (no se completaba nada) y, tras `set model`, los ids del modelo de **AGY**, que salen en vivo del nuevo verbo **`glot models`** (el catálogo de perfiles y modelos, campo 7); y el **validador puede leer lo que revisa**: la orden de reserva añade `--add-dir` con la raíz —la especificación, la plantilla del README y el acta viven en el monorepo, fuera del submódulo— y un `GLOT_VALIDATOR` propio cita `{root}`, `{module_dir}`, `{model}` y `{effort}` | **No abre capa**: fix sobre la 1.6.2; la rama `fix/repo/glot-v1.6.3` ya lleva el número de la entrega que cierra | ✅ cerrada (recogida en la 1.7.0) |
| 1.7.0 | los delegados como palanca de límites y de coste (recoge la 1.6.3/1.6.4 sin cerrar) | 4a–8 | **Un tercer delegado y el modelo por alias**: `shellgpt` (ShellGPT, con la clave de OpenRouter en el entorno del autor y nunca en el repositorio) entra en `ask` con `GLOT_DELEGATE_SGPT`, y el modelo de **AGY** y de **shellgpt** se fija por sprint con un **alias** —`glot set antigravity-model <gemini\|sonnet>` y `glot set shell-gpt-model <default\|qwen\|gemini\|kimi>`— contra el catálogo nuevo [`data/delegates.tsv`](../data/delegates.tsv) (ordenado de más barato a más caro), que publica el verbo **`glot delegates`** y completa el autocompletado, incluido **`glot finish`**, que faltaba; los ids de AGY se actualizan a los nombres nuevos —el esfuerzo va en el nombre: `gemini-3.8-flash-low`, `claude-sonnet-5-5-low`— y `finish` conserva **las dos** claves de modelo al limpiar el sprint. **Recoge el trabajo de la 1.6.3/1.6.4**, que estaba en `main` sin cerrar | **No abre capa**: cierra los delegados como palanca de límites y de coste; el roadmap sigue esperando la L9 | ✅ cerrada |
| 1.7.1 | fix de la 1.7.0 | 4a–8 | **Se retira `shellgpt` y entra `aider`**: ShellGPT no es agéntico —solo imprime texto, no crea ni edita ficheros—, así que el tercer delegado pasa a **Aider** (agéntico y compatible con OpenRouter), con `GLOT_DELEGATE_AIDER`, la clave de estado `aider-model` (alias `default`, `qwen`, `gemini`, `kimi`) y el marcador nuevo **`{spec}`** en la orden del delegado, que la línea publicada usa para dar a Aider las fuentes por `--read` (plantilla, guía y especificación); la línea pasa `--model openrouter/<id>` condicionado al alias y prohíbe a Aider commitear (`--no-auto-commits`), porque el commit es de `glot save` | **No abre capa**: fix sobre la 1.7.0; la rama `fix/repo/glot-v1.7.1` ya lleva el número de la entrega que cierra | ✅ cerrada |
| 1.7.2 | fix de la 1.7.1 | 4a–8 | **Se retira `aider`**: Aider escribe artefactos pero **no ejecuta** comandos de shell (`--yes-always` responde que no a los que propone el modelo), así que no puede cerrar los pasos con puerta; quedan `copilot` y `antigravity`, desaparecen `GLOT_DELEGATE_AIDER` y la clave `aider-model`, se retira el modelo `-` (alias `default`) y el marcador **`{spec}`** de la 1.7.1 se conserva para cualquier delegado | **No abre capa**: fix sobre la 1.7.1; la rama `fix/repo/glot-v1.7.2` ya lleva el número de la entrega que cierra | ✅ cerrada |
| 1.7.3 | fix de la 1.7.2 | 4a–8 | **El reparto por encargo con Copilot y OpenRouter**: `balanced` (`gpt-5.6-terra`) escribe el **contrato** y la **suite**, `deep` (`claude-sonnet-5`) la **implementación** y el perfil de **OpenRouter** (`qwen/qwen3.7-plus`, esfuerzo `low`) cubre el **andamiaje**, la **corrección** y la **documentación** —los tres modelos de siempre no cambian—; la clave `copilot-model` cambia de modelo **solo** cuando el del perfil ya es de OpenRouter (nunca toca `terra` ni `sonnet`), `ask`/`validate` apuntan el proveedor propio **sin pisar** el del autor y el esfuerzo del perfil **viaja en la orden** (`--reasoning-effort {effort}`), que antes solo lo aplicaba el validador | **No abre capa**: fix sobre la 1.7.2; la rama `fix/repo/glot-v1.7.3` ya lleva el número de la entrega que cierra | ✅ cerrada |
| 1.7.4 | fix de la 1.7.3 | 4a–8 | **El generador de OCaml se ejecuta desde la fase**: `dune init proj {module}` **crea** el directorio del proyecto él mismo, así que la fila de `data/init_sequences.tsv` pasa de `module` a `phase` y el andamiaje deja de anidarse en `{module}/{module}/`; la guía de inicialización nombra los **cinco** generadores que crean la carpeta (`common-lisp`, `julia`, `clojure`, `racket` y `ocaml`), la columna de artefactos del catálogo pasa a `lib/dune` y el arnés fija el conjunto. Cierra además `algorithms/data_structures_basics` de OCaml con el layout generado (`lib/`, `bin/`, `test/`, `dune-project` con `lang 3.24` y `{module}.opam`) y homologa calculator, numbers y naive_sort a él | **No abre capa**: fix sobre la 1.7.3; la rama `fix/repo/glot-v1.7.4` ya lleva el número de la entrega que cierra | ✅ cerrada |
| 1.7.5 | fix de la 1.7.4 | 4a–8 | **El verificador de Perl apunta al layout real**: el catálogo compilaba `src/{module}.pl`, ruta que desapareció al homologar los cuatro módulos de Perl a `lib/` + `test/`, así que la evidencia salía en rojo (`Can't open perl script`) con la suite en verde. Ahora compila todos los fuentes bajo `lib/` —`.pl` y `.pm`, con `-Ilib`— y la guía de inicialización lo documenta | **No abre capa**: fix sobre la 1.7.4; la rama `fix/repo/glot-v1.7.5` ya lleva el número de la entrega que cierra | ✅ cerrada |
| 1.7.6 | fix de la 1.7.5 | 4a–8 | **El andamiaje de Perl pasa a `manual`**: `module-starter` generaba `Makefile.PL`, `lib/{module}.pm` y `t/`, que no es el layout homologado; la fila del catálogo queda con `mkdir -p lib test`, el paso único sale de `init_sequences.tsv` y la guía lo lee de la tabla maestra. Cierra la corrección de Perl que abrió la v1.7.5 (verificador `lib/` + `-Ilib`) | **No abre capa**: fix sobre la 1.7.5; la rama `fix/repo/glot-v1.7.6` ya lleva el número de la entrega que cierra | ✅ cerrada |
| 1.7.7 | fix de la 1.7.6 | 4a–8 | **El layout de R es el de un paquete**: la fila del catálogo apuntaba a `src/{module}.R` y a `Rscript test/run_tests.R`, rutas que desaparecieron al homologar los cuatro módulos de R a `DESCRIPTION` + `NAMESPACE` + `R/` + `tests/testthat/`, así que el andamiaje pasa a `mkdir -p R tests/testthat`, el runner a `make test` (`testthat::test_local()`, que carga el paquete sin instalarlo) y el verificador a los fuentes de `R/`; la guía de inicialización lo documenta | **No abre capa**: fix sobre la 1.7.6; la rama `fix/repo/glot-v1.7.7` ya lleva el número de la entrega que cierra | ✅ cerrada |
| 1.7.8 | fix de la 1.7.7 | 4a–8 | **El estándar de Racket es `raco new library {module}`** —el layout lib/test/doc de la comunidad— con su render portátil (`mv` + `sed -i` de GNU, porque el `render-template.sh` del template es interactivo y de BSD, y sin él los cuatro `info.rkt` conservan los marcadores `<project>`/`<username>`), el borrado de `.github/`, `pull_request_template.md`, `render-template.sh` y `profile/`, y las suites requiriendo la librería por ruta relativa para correr sin enlazar paquetes; el runner pasa a `raco test -x .`, porque `racket test/run_tests.rkt` no existía en los dos módulos de un solo archivo y, en los tres que sí lo tienen, **salía con código 0 aunque la suite fallara** (falso verde en `test`/`evidence`) | **No abre capa**: fix sobre la 1.7.7; la rama `fix/repo/glot-v1.7.8` ya lleva el número de la entrega que cierra | ✅ cerrada |
| 2.1.0 | L4/L6.5 y andamiaje / scaffolding | 4a–8 | Tres rutas con `--delegate`, configuración BYOK y overrides por encargo; Sonnet para suite; revisión de acciones repetibles y recetas manuales de los 50 lenguajes / Three routes, BYOK, constrained overrides and scaffold review | Continúa v2.0.3 y recoge la revisión residual del plan 1.8.0 / Continues v2.0.3 and carries residual 1.8.0 review | ⏳ cierre en curso; quedan seguimientos nativos de scaffold/runner / closure in progress; native scaffold/runner follow-ups remain |
| ⏳ | 1.8.0 (plan histórico / historical plan) | 4a | **El reparto entre `new` y `scaffold`**: iniciado por v2.0.0/v2.0.3; la revisión residual de archivos, renombrados y notas automatizables se incorpora a v2.1.0 / Split introduced by v2.0.0/v2.0.3; residual adaptation review carried into v2.1.0 | No es una entrega futura independiente / Not a separate future release | Revisión residual en v2.1.0 / Residual review in v2.1.0 |
| ⏳ | L9 | — | Versión esperada por lenguaje y comprobación/instalación | Segunda acepción de «manejador de versiones»; llega después del ciclo del roadmap |
### Deuda técnica / Technical debt

#### ⏳ Abierta — la paga la v1.8.0 / Open — v1.8.0 pays it

**ES:** Una entrada, declarada el **2026-10-12** al homologar `v` + `data_structures_basics` (rama `feat/algorithms/data-structures-basics`): **`v init --lib` no se completó**. La fila de `v` en [`data/init_sequences.tsv`](../data/init_sequences.tsv) declara `expect` como modo y como completado, con las respuestas `<vacio>|0.1.0|<defecto>`, pero el andamiaje quedó sin normalizar: el directorio del módulo conservaba el **`.git` anidado** que crea `v` —un repositorio `master` **sin commits**, con los seis archivos sin confirmar— y el `tests/` sin llevar a `test/`, que es justo lo que la nota del dato y la [guía de inicialización](../../docs/core/00_Project_Initialization_Guide.md) piden deshacer. Medido el 2026-10-12 desde el submódulo: `git add core/algorithms/data_structures_basics/` responde `error: 'core/algorithms/data_structures_basics/' does not have a commit checked out` y `fatal: adding files failed`; el árbol queda sucio, así que `glot use`/`new` no tocan nada y el ciclo se frena hasta normalizar **a mano**. Además, la respuesta de versión no llegó al `v.mod` (`version: '0.0.1'` y `license: 'GNU'` frente al `0.1.0` declarado). Causa probable —**no medida**: el comando es **interactivo** y el tooling no tiene con qué conducir ese tipo de inicializador; queda a la revisión de la próxima versión.

**EN:** One entry, declared on **2026-10-12** while homologating `v` + `data_structures_basics` (branch `feat/algorithms/data-structures-basics`): **`v init --lib` did not complete**. The `v` row in [`data/init_sequences.tsv`](../data/init_sequences.tsv) declares `expect` for both the mode and the completion, with the answers `<vacio>|0.1.0|<defecto>`, yet the scaffolding was left unnormalised: the module directory still held the **nested `.git`** that `v` creates —a `master` repository **with no commits**, six files uncommitted— and `tests/` was not moved to `test/`, which is exactly what the datum's note and the [initialisation guide](../../docs/core/00_Project_Initialization_Guide.md) ask to undo. Measured on 2026-10-12 from the submodule: `git add core/algorithms/data_structures_basics/` answers `error: 'core/algorithms/data_structures_basics/' does not have a commit checked out` and `fatal: adding files failed`; the tree stays dirty, so `glot use`/`new` touch nothing and the cycle stalls until it is normalised **by hand**. The version answer did not reach `v.mod` either (`version: '0.0.1'` and `license: 'GNU'` against the declared `0.1.0`). Probable cause —**not measured**: the command is **interactive** and the tooling has nothing to drive that kind of initializer with; it is left for the next version to review.

| Deuda | Qué la cierra / What closes it |
|-------|--------------------------------|
| El `new` de `v` **no completa `v init --lib`**: deja el módulo con el `.git` anidado de `v` —repositorio **sin commits**: `?? .editorconfig`, `?? .gitattributes`, `?? .gitignore`, `?? data_structures_basics.v`, `?? tests/`, `?? v.mod`— y con `tests/` sin renombrar, así que el `git add` del submódulo falla (`does not have a commit checked out`), el árbol se queda sucio —`use`/`new` no tocan nada— y la normalización que el dato nombra («quitar el `.git` anidado que crea `v` y llevar `tests/` a `test/`») se hizo **a mano**. La fila declara `expect` en el modo y en el completado, de modo que el dato espera una conducción que no llegó a ocurrir. Medido el 2026-10-12 en `v/core/algorithms/data_structures_basics` | Conducir el inicializador **por `expect`** como la fila declara —o dar el camino no interactivo— y **ejecutar o comprobar el completado** que el dato nombra: `rm:{module}/.git` y `mv {module}/tests {module}/test` en las filas `scaffold` del dato, o como comprobación del `4a`, para que el árbol quede limpio y confirmable. Revisar de paso que las respuestas de la columna 7 llegan al `v.mod` (`version: '0.1.0'` y no el defecto `0.0.1`). Comprobación de ciclo completo: un `glot new` de `v` y su `4a` |

**ES:** **Medido el 2026-10-12, en el módulo que lo destapó** (`v/core/algorithms/data_structures_basics`): el andamiaje quedó en la forma cruda del inicializador —`data_structures_basics.v` en la raíz del módulo, `tests/` (que **es** la carpeta que crea `v init --lib`), `.editorconfig`, `.gitignore` y un `v.mod` con `version: '0.0.1'` y `license: 'GNU'` en vez de la `0.1.0` declarada y la `MIT` de los módulos homologados— y la evidencia salía en **rojo**: el verificador declarado en el catálogo es `v fmt -verify src` y no existía `src/`. Corregido a mano: el fuente pasa a `src/data_structures_basics.v` con `module src`, la suite conserva `tests/` y cambia su import a `data_structures_basics.src`, y el `v.mod` se alinea con `numbers`/`calculator`/`naive_sort`. Ojo con la fila del dato: su columna de completado pide `mv {module}/tests {module}/test`, pero `tests/` es lo que genera el propio inicializador (medido con `v init --lib`), así que esa normalización borraría un artefacto idiomático —decisión pendiente—; lo que sí falta es que el dato contemple el `src/` que el verificador exige.

**EN:** **Measured on 2026-10-12, on the module that uncovered it** (`v/core/algorithms/data_structures_basics`): the scaffolding stayed in the initializer's raw shape —`data_structures_basics.v` at the module root, `tests/` (which **is** the folder `v init --lib` creates), `.editorconfig`, `.gitignore` and a `v.mod` with `version: '0.0.1'` and `license: 'GNU'` instead of the declared `0.1.0` and the `MIT` of the homologated modules— and the evidence came out **red**: the catalogue's declared verifier is `v fmt -verify src` and no `src/` existed. Fixed by hand: the source moves to `src/data_structures_basics.v` with `module src`, the suite keeps `tests/` and changes its import to `data_structures_basics.src`, and `v.mod` is aligned with `numbers`/`calculator`/`naive_sort`. Careful with the datum's row: its completion column asks for `mv {module}/tests {module}/test`, but `tests/` is what the initializer itself generates (measured with `v init --lib`), so that normalisation would delete an idiomatic artefact —a pending decision—; what is indeed missing is the datum covering the `src/` the verifier requires.

#### ⏳ Abierta — retirada por módulo y punteros a mano / Open — per-module retirement and hand-made pointers

**ES:** Dos entradas, medidas el **2026-10-12** al preparar la retirada de `naive_sort`, `numbers` y `calculator` (los tres módulos homologados antes de `data_structures_basics`) para pasarlos por auditoría: (1) **no hay verbo para deshacer un cierre**: `close` y `finish` solo suman —actualizan el gitlink y registran el cierre—, y `clean` se limita a `git clean -Xfd` en el directorio del módulo más `submodule sync`, así que retirar un módulo (borrar sus rutas y bajar los contadores `X/50`) queda **entero en manos del autor** con git a mano; y (2) el **atajo documentado del puntero** —`git add {lang} && git commit -m "chore(submodule): update {lang} pointer"` en la rama activa, que `SPRINT.md` ofrece como *workaround*— **salta el portón de `pointer`**, que sí frena cuando la rama del sprint tiene commits que el `main` del submódulo no tiene: medido en `prolog`, cuyo gitlink apunta al tip de `feat/algorithms/data-structures-basics` (`ed42ba7`) mientras su `main` (`69f1e9f`) no contiene el módulo, y `glot status` lo muestra (`prolog feat/algorithms/data-structures-basics ok clean`) sin marcarlo como error. La causa por la que ese cierre se hizo a mano **no se midió**.

**EN:** Two entries, measured on **2026-10-12** while preparing the retirement of `naive_sort`, `numbers` and `calculator` (the three modules homologated before `data_structures_basics`) so they can go through audit: (1) there is **no verb to undo a closure**: `close` and `finish` only add —they update the gitlink and record the closure— and `clean` is limited to `git clean -Xfd` in the module directory plus `submodule sync`, so retiring a module (deleting its paths and lowering the `X/50` counters) is left **entirely to the author** with plain git; and (2) the **documented pointer shortcut** —`git add {lang} && git commit -m "chore(submodule): update {lang} pointer"` on the active branch, which `SPRINT.md` offers as a workaround— **bypasses `pointer`'s gate**, which does stop when the sprint branch has commits the submodule's `main` does not: measured on `prolog`, whose gitlink points at the tip of `feat/algorithms/data-structures-basics` (`ed42ba7`) while its `main` (`69f1e9f`) does not contain the module, and `glot status` shows it (`prolog feat/algorithms/data-structures-basics ok clean`) without flagging it as an error. Why that closure was done by hand **was not measured**.

| Deuda | Qué la cierra / What closes it |
|-------|--------------------------------|
| No hay verbo para **retirar un módulo** ni para deshacer un cierre: `close`/`finish` solo añaden y `clean` solo borra artefactos ignorados. Medido el 2026-10-12 al planear la retirada de `naive_sort`, `numbers` y `calculator` en los 50 submódulos (los commits que los introdujeron añadieron entre 2 y 30 rutas de `core/`, así que no hay un commit por módulo que revertir) | Un verbo `retire` (o `unclose`) que borre las rutas del módulo en el submódulo, baje el contador del roadmap y el registro del checklist, y deje el gitlink confirmado; mientras no exista, la retirada es `git rm -r` + commit por lenguaje y edición a mano de los contadores |
| El **puntero a mano** (workaround de `SPRINT.md`) salta el portón de `pointer`, y ni `status` ni `close` avisan de que el gitlink del lenguaje apunta a una rama sin integrar. Medido en `prolog` el 2026-10-12 (`ed42ba7` frente a un `main` en `69f1e9f`) | Que `status`/`doctor` marquen el gitlink cuyo commit no está en el `main` del submódulo, y que `close` lo compruebe también cuando el puntero se confirmó a mano |

#### ⏳ Abierta — artefactos versionados contra la compuerta de árbol limpio / Open — tracked artifacts against the clean-tree gate

**ES:** Una entrada, medida el **2026-12-04** sobre `csharp/core/algorithms/efficient_sort` en `main` (`ff2acf9`, tras fusionar `feat/algorithms/efficient-sort`). El síntoma: `glot test csharp algorithms/efficient_sort` pasa (**35/35**) y, aun así, el submódulo queda sucio —`glot use`/`save` lo ven sucio y el monorepo muestra `m csharp`—, de modo que no se llega a un estado limpio por más que se confirme. La cadena medida tiene tres eslabones. (1) **El módulo versiona artefactos de compilación**: 25 archivos de `bin/` y `obj/` entraron en el índice con `282e068 chore(algorithms): create efficient_sort module`; el `.gitignore` del módulo (`bin/`, `obj/`) llegó en el mismo andamiaje (`b129fb5`) pero **la regla de ignorar no se aplica nunca a lo ya rastreado**, así que quedaron dentro para siempre. Medido: `git ls-files | grep -E "/(bin|obj)/"` da 25 rutas y **todas** son de `efficient_sort`; ningún otro módulo de C# las tiene. (2) **.NET mete el hash del commit en un archivo rastreado**: el SDK genera `[assembly: AssemblyInformationalVersion("1.0.0+<sha de HEAD>")]` en `obj/Debug/net10.0/*.AssemblyInfo.cs` —propiedad `IncludeSourceRevisionInInformationalVersion`, `true` por defecto desde .NET 8 y **no** desactivada en los dos `.csproj`—, y además reescribe `AssemblyInfoInputs.cache` y `csproj.AssemblyReference.cache`. El archivo confirmado llevaba `+cdc4c4c` y, tras el merge, la primera compilación lo dejó en `+ff2acf9`. (3) **`glot` mide la limpieza con `git status --porcelain`** —en `_glot_cmd_save` (`scripts/glot.sh`, ~3198) y en la compuerta de árbol limpio de `use`/`progress` (~5497 y ~5507)—, que no distingue los cambios del autor de los artefactos regenerados, y **su propio verbo `test` es el que dispara la reescritura**. Por eso confirmar no arregla nada: el commit nuevo cambia HEAD y la compilación siguiente vuelve a escribir el hash —un bucle de *churn*—, y sobre `main` es imposible llegar limpio porque el merge cambió HEAD sin tocar los artefactos. Remedio inmediato aplicado **del lado del módulo**: `git rm -r --cached` de los 25 archivos (siguen en disco, ya cubiertos por el `.gitignore`); medido después: `glot test` sigue en **35/35** y `git status` queda con las 25 eliminaciones preparadas y **cero** modificaciones, es decir, compilar ya no ensucia el árbol. Falta el commit del autor.

**EN:** One entry, measured on **2026-12-04** on `csharp/core/algorithms/efficient_sort` at `main` (`ff2acf9`, after merging `feat/algorithms/efficient-sort`). The symptom: `glot test csharp algorithms/efficient_sort` passes (**35/35**) and yet the submodule stays dirty —`glot use`/`save` see it dirty and the monorepo shows `m csharp`—, so no commit ever reaches a clean state. The measured chain has three links. (1) **The module versions build artifacts**: 25 files under `bin/` and `obj/` entered the index with `282e068 chore(algorithms): create efficient_sort module`; the module's `.gitignore` (`bin/`, `obj/`) arrived with the same scaffold (`b129fb5`) but **ignore rules never apply to already-tracked files**, so they stayed in for good. Measured: `git ls-files | grep -E "/(bin|obj)/"` returns 25 paths and **all** of them belong to `efficient_sort`; no other C# module has any. (2) **.NET writes the commit hash into a tracked file**: the SDK generates `[assembly: AssemblyInformationalVersion("1.0.0+<HEAD sha>")]` in `obj/Debug/net10.0/*.AssemblyInfo.cs` —property `IncludeSourceRevisionInInformationalVersion`, `true` by default since .NET 8 and **not** disabled in either `.csproj`— and also rewrites `AssemblyInfoInputs.cache` and `csproj.AssemblyReference.cache`. The committed file carried `+cdc4c4c` and, after the merge, the first build left it at `+ff2acf9`. (3) **`glot` reads cleanliness with `git status --porcelain`** —in `_glot_cmd_save` (`scripts/glot.sh`, ~3198) and in the clean-tree gate of `use`/`progress` (~5497 and ~5507)—, which cannot tell the author's edits from regenerated artifacts, and **its own `test` verb is what triggers the rewrite**. That is why committing fixes nothing: the new commit changes HEAD and the next build writes the hash again —a churn loop—, and on `main` a clean state is unreachable because the merge changed HEAD without touching the artifacts. Immediate remediation applied **on the module side**: `git rm -r --cached` of the 25 files (they stay on disk, already covered by `.gitignore`); measured afterwards: `glot test` still **35/35** and `git status` shows the 25 staged deletions and **zero** modifications, that is, building no longer dirties the tree. The author's commit is still pending.

| Deuda | Qué la cierra / What closes it |
|-------|--------------------------------|
| La compuerta de árbol limpio (`_glot_cmd_save` y la de `use`/`progress`) lee `git status --porcelain` sin separar los cambios del autor de los artefactos regenerados, así que un módulo que versiona `bin/`/`obj/` aparece sucio **después de cada `glot test`**. Medido el 2026-12-04 en `csharp/core/algorithms/efficient_sort` (25 rutas, `AssemblyInfo.cs` con `1.0.0+<sha>`), donde confirmar no ayuda porque el commit nuevo cambia HEAD y la compilación reescribe el hash | Que la lectura de limpieza **distinga y excluya** las rutas de artefactos rastreadas (`bin/`, `obj/`, `target/`, `build/`, `dist/`, `node_modules/`, `__pycache__/`, `.gradle/`, `_build/`, `deps/`) con un aviso único, o que `doctor` las publique en una línea `tracked_artifacts:` y `use`/`save` avisen de que el módulo las versiona. Comprobación: un módulo que rastrea `bin/`/`obj/` deja de aparecer sucio tras `glot test`, y `doctor` lo nombra |
| El andamiaje copia el `.gitignore` del lenguaje pero **no comprueba que no quede ningún artefacto en el índice**, y la regla de ignorar no puede deshacer un `git add` previo: en C# el `AssemblyInfo.cs` generado incluye el hash del commit, así que incluso confirmando los artefactos se vuelven a modificar en cada compilación (bucle de *churn*) | Cerrar el caso en el **andamiaje**: dejar el `.gitignore` antes de la primera compilación y verificar tras generar (o en el `4a`) que `git ls-files` no devuelve rutas de `bin/`/`obj/`/`target/`/…; y, como paliativo documentado para SDK que embeben el hash, `IncludeSourceRevisionInInformationalVersion=false`. Encaja con la comprobación de scaffolds que la **v2.1.0** dejó declarada como límite de verificación |

#### ✅ Cerrada — Dart (declarada v1.6.5) / Closed — Dart (declared v1.6.5)

**ES:** Esta sección registra dos entradas ya cerradas: C# el **2026-11-23**
y Dart el **2026-11-24**, como se documenta abajo. La entrada de Dart se
declaró el **2026-10-03**.

**EN:** This section records two closed entries: C# on **2026-11-23** and Dart
on **2026-11-24**, as documented below. The Dart entry was declared on
**2026-10-03**.

**ES:** **Estado el 2026-10-02 (v1.6.5, en curso):** el **dato** ya lleva el paso —la secuencia de `csharp` termina en `dotnet add test/{Module}.Tests/{Module}.Tests.csproj reference src/{Module}/{Module}.csproj`—, la **guía** refleja ese paso y deja el completado en `Class1.cs`, `UnitTest1.cs` y el `.gitignore`, el encargo [`scaffold`](../prompts/scaffold.prompt.md) nombra el resto y el harness tiene su caso. La medición del mismo día, sobre el módulo que lo destapó, dice lo que estaba en juego: añadida la referencia **a mano**, `dotnet test {Module}.slnx` **pasa a compilar `src/`** y falla con **tres errores y un aviso en `Node.cs`** —`CS0161` («not all code paths return a value»), `CS0246` («the type or namespace name `get` could not be found») y `CS0168`— que hasta entonces eran **invisibles**, porque sin la referencia el proyecto de producción **ni se compila**. Falta la **comprobación de ciclo completo**: un `glot new` de C# y su `4a`.

**EN:** **Status on 2026-10-02 (v1.6.5, in progress):** the **datum** already carries the step —`csharp`'s sequence ends with `dotnet add test/{Module}.Tests/{Module}.Tests.csproj reference src/{Module}/{Module}.csproj`—, the **guide** reflects that step and leaves the completion to `Class1.cs`, `UnitTest1.cs` and the `.gitignore`, the [`scaffold`](../prompts/scaffold.prompt.md) request names the leftover and the harness has its case. The same day's measurement, on the module that uncovered it, tells what was at stake: with the reference added **by hand**, `dotnet test {Module}.slnx` **starts compiling `src/`** and fails with **three errors and a warning in `Node.cs`** that until then were **invisible**, because without the reference the production project is **never compiled**. What remains is the **end-to-end check**: a C# `glot new` and its `4a`.

**ES — Cierre C# (2026-11-23):** en un proyecto temporal con .NET 10.0.115
se ejecutó la secuencia del catálogo, incluido `dotnet add reference`; una
prueba importó un tipo de producción y `dotnet test` aprobó el caso. `glot -n
new` mostró los cinco pasos y `glot -n scaffold` mostró la retirada de las
muestras. `Class1.cs` y `UnitTest1.cs` solo se retiran si coinciden con las
muestras medidas de .NET 10 tras normalizar BOM/CRLF; se preservan cambios y
se bloquean symlinks. `scaffold` también copia un `.gitignore` .NET medido solo
cuando falta; el harness verifica las muestras, `bin/`, `obj/`, dry-run y
preservación de un ignore propio. La fila C# de la tabla siguiente queda como
registro histórico; la deuda de Dart se cerró con el runner descrito abajo.

**EN — C# closure (2026-11-23):** in a temporary .NET 10.0.115 project, the
catalogue sequence was executed, including `dotnet add reference`; a test
imported a production type and `dotnet test` passed. `glot -n new` showed all
five steps and `glot -n scaffold` showed sample removal. `Class1.cs` and
`UnitTest1.cs` are removed only when they match the measured .NET 10 samples
after BOM/CRLF normalization; edits are preserved and symlinks are blocked.
Scaffold also copies a measured .NET `.gitignore` only when missing; the
harness verifies samples, `bin/`, `obj/`, dry-run and preservation of an
authored ignore file. The C# row below is historical; the Dart debt was closed
with the runner described below.

| Deuda | Qué la cierra / What closes it |
|-------|--------------------------------|
| La secuencia de `csharp` en [`data/init_sequences.tsv`](../data/init_sequences.tsv) son **cuatro comandos** —`dotnet new sln`, `dotnet new classlib`, `dotnet new xunit` y `dotnet sln add`— y **ninguno** crea el `<ProjectReference>` del proyecto de pruebas al de producción. La **columna 8** de ese mismo paso ya lo dice —«`<ProjectReference>` a `src`, borrar `Class1.cs` y `UnitTest1.cs`, `.gitignore`»— y la [guía de inicialización](../../docs/core/00_Project_Initialization_Guide.md) lo repite en su columna *Completado posterior*, pero es **una nota informativa**: `new` la imprime (`_glot_init_completion_report`) y **no la ejecuta ni la comprueba**. Medido el 2026-10-02 en `csharp/core/algorithms/data_structures_basics`: el `.slnx` **sí** incluye los dos proyectos (el de `src` y el de `test`), el `csproj` de pruebas **no** tiene `<ProjectReference>` —solo `xunit`, `Microsoft.NET.Test.Sdk` y `coverlet`— y `dotnet test {Module}.slnx` **arranca y pasa un caso de plantilla** (`Failed: 0, Passed: 1`); eso es lo que hace pasar el `4a`, cuyo requisito es «que el runner arranque», y lo que deja el hueco **escondido hasta el `4c`**, donde la suite no ve `Node`, `LinkedList`, `Stack` ni `Queue` (**CS0246/CS0103**). El encargo [`scaffold`](../prompts/scaffold.prompt.md) cubre restos parecidos —runner de ejemplo, framework sin runner, autoloader obsoleto, nombres de plantilla, layout divergente, andamiaje de otro fin— pero **ninguna fila nombra la referencia entre proyectos**; el síntoma sí está descrito, en la fila del autoloader («clase o símbolo no encontrado»), y el remedio que da (`dotnet restore`) no la crea. De la misma nota quedan **`bin/` y `obj/` sin ignorar** —medido: `git check-ignore` no devuelve ninguna regla para el módulo y la raíz solo tiene `_experimental/**/obj/`, mientras los otros cinco módulos de C# del repo tienen `.gitignore`—, con el riesgo de que `save` (**`git add -A` del submódulo**) confirme los artefactos de build; y `UnitTest1.cs`, que es del `4c`, porque lo sustituye la suite | **Automatizarlo como comando**, que es lo acordado al pagar *el completado es informativo* (la v1.3.0 lo hizo así con los dos `alr with` de Ada): añadir a la secuencia de `csharp` un **quinto paso** —`dotnet add test/{Module}.Tests/{Module}.Tests.csproj reference src/{Module}/{Module}.csproj`— y hacer del `.gitignore` un paso más de la secuencia, o dejarlo al `4a`, que ya tiene su sección. La comprobación es **doble**: que `dotnet test {Module}.slnx` siga arrancando **y** que el proyecto de pruebas resuelva **un tipo del contrato**. Conviene además nombrarlo en [`scaffold.prompt.md`](../prompts/scaffold.prompt.md) como resto propio —«el proyecto de pruebas no ve al de producción»—, con el mismo criterio que las otras filas, porque la nota del dato solo protege si alguien la lee |
| **ES:** **Segunda entrada, declarada el 2026-10-03** al cerrar el sprint de **Dart** (`dart` + `data_structures_basics`, rama `feat/algorithms/data-structures-basics`): el **comando nativo de pruebas** de `dart` en [`data/languages.tsv`](../data/languages.tsv) es `dart test · dart analyze` —lleva pegados el separador `·` de la tabla de la guía y el **verificador**, que ya vive en la columna 5—. `glot test` y `glot evidence` ejecutan esa columna **literal, con `eval`** (`_glot_cmd_run`), así que `dart test` recibe `·`, `dart` y `analyze` como **rutas de fichero** y el paso sale en rojo aunque la suite esté verde. Medido el 2026-10-03: `dart test` = `All tests passed!` y `dart analyze` = `No issues found!`, mientras `glot test` moría con `Failed to load "·" / "dart" / "analyze": Does not exist` y `glot evidence` escribía `test_exit=1`, `test_cmd=dart test · dart analyze` y `verdict=red` en `docs/evidence/algorithms/data_structures_basics/dart.md`. El arnés no lo ve porque compara esta columna con la última celda de la fila `dart` de la guía, que arrastra el mismo texto: las dos vistas coinciden en el error. Es la **única** fila del catálogo con `·` en la columna 4. **EN:** **Second entry, declared on 2026-10-03** while closing the **Dart** sprint (`dart` + `data_structures_basics`, branch `feat/algorithms/data-structures-basics`): `dart`'s **native test command** in `data/languages.tsv` is `dart test · dart analyze` —it carries the guide table's `·` separator plus the **verifier**, which already lives in column 5—. `glot test` and `glot evidence` run that column **literally, through `eval`**, so `dart test` receives `·`, `dart` and `analyze` as **file paths** and the step turns red even when the suite is green. Measured on 2026-10-03: `dart test` = `All tests passed!` and `dart analyze` = `No issues found!`, while `glot test` died with `Failed to load "·" / "dart" / "analyze": Does not exist` and `glot evidence` wrote `test_exit=1`, `test_cmd=dart test · dart analyze` and `verdict=red` into `docs/evidence/algorithms/data_structures_basics/dart.md`. The harness cannot see it because it compares this column with the last cell of the guide's `dart` row, which drags the same text: both views agree on the error. It is the **only** catalogue row with `·` in column 4. | **ES:** Corregir el **dato** —columna 4 a `dart test`— y, a la vez, la **guía** (última celda de la fila `dart` de [`00_Project_Initialization_Guide.md`](../../docs/core/00_Project_Initialization_Guide.md), sin el `·` ni el `dart analyze`), porque el arnés ([`glot_test.sh`](../tests/glot_test.sh)) compara las dos vistas y hay que moverlas juntas; `dart analyze` sigue siendo la columna 5 y ya está documentado en [`data/README.md`](../data/README.md). **Regenerar el acta** del sprint, que quedó roja y con el comando roto, antes de `glot close` (exige `verdict=green`). Opcional: un caso del arnés que rechace `·` en la columna 4 —mueve el contador del arnés—. **EN:** Fix the **datum** —column 4 to `dart test`— and the **guide** at the same time (last cell of the `dart` row in `00_Project_Initialization_Guide.md`, without the `·` and the `dart analyze`), because the harness compares both views and they must move together; `dart analyze` stays as column 5 and is already documented in `data/README.md`. **Regenerate the sprint record**, left red and with the broken command, before `glot close` (it requires `verdict=green`). Optional: a harness case rejecting `·` in column 4 —it moves the harness counter—. |

**ES:** **Estado el 2026-10-03:** el **dato** y la **guía** ya están corregidos (`dart test` en la columna 4, sin el `·`), el acta se regeneró **en verde** (`verdict=green`, `test_exit=0`, `verify_exit=0`) y el arnés sigue en **950/0**. La copia instalada del `HOME` queda `install_stale: yes` hasta un `glot install` lanzado **desde el clon** (el de la copia solo se recopia). Queda solo lo **opcional**: el caso del arnés que rechace `·` en la columna 4.

**EN:** **Status on 2026-10-03:** the **datum** and the **guide** are already fixed (`dart test` in column 4, without the `·`), the record was regenerated **green** (`verdict=green`, `test_exit=0`, `verify_exit=0`) and the harness is still at **950/0**. The installed copy in `HOME` stays `install_stale: yes` until a `glot install` run **from the clone** (the copy's own only re-copies itself). Only the **optional** part remains: the harness case rejecting `·` in column 4.

**ES — Cierre Dart (2026-11-24):** además de conservar la corrección del
comando nativo `dart test`, el catálogo y la guía usan ahora el runner
`dart_test.sh`, que rechaza suites vacías y solo omitidas. El harness comprueba
el comando exacto del catálogo y los casos aprobados, mixtos, omitidos,
resumen ausente/ambiguo y propagación del fallo del proceso. La prueba nativa
del módulo homologado pasó **3 casos**; Dart 3.12.2 confirmó que una suite solo
omitida devuelve éxito, causa que el runner ahora detecta.

**EN — Dart closure (2026-11-24):** in addition to preserving the corrected
native `dart test` command, the catalogue and guide now use `dart_test.sh`,
which rejects empty and all-skipped suites. The harness checks the exact
catalogue command and passing, mixed, skipped-only, missing/ambiguous summary
and process-failure cases. The homologated module's native suite passed **3
cases**; Dart 3.12.2 confirmed that an all-skipped suite exits successfully,
which the runner now detects.

#### ⏳ Abierta — la paga la v1.6.1 / Open — v1.6.1 pays it

**ES:** Una entrada, en **dos filas**, declarada el **2026-09-29** al retomar `common-lisp` + `data_structures_basics`: la inicialización de Common Lisp usa **`quickproject`**, que deja el proyecto **plano**, y el generador de la comunidad es **`fukamachi/cl-project`**; medido ese mismo día, **incluso generando con `cl-project` quedan seis correcciones** hasta dejar el andamiaje homologado, y el módulo corregido (`common-lisp/core/algorithms/data_structures_basics/`) queda como **referencia** de cómo tiene que quedar un andamiaje de Common Lisp.

**EN:** One entry, in **two rows**, declared on **2026-09-29** when `common-lisp` + `data_structures_basics` was resumed: Common Lisp's initialisation uses **`quickproject`**, which leaves the project **flat**, and the community's generator is **`fukamachi/cl-project`**; measured that same day, **even when generated with `cl-project` six corrections remain** before the scaffolding is homologated, and the corrected module is kept as the **reference** for what a Common Lisp scaffolding must look like.

**ES:** **Estado el 2026-09-30 (v1.6.1, en curso):** el **dato** ya está cambiado —la secuencia de `common-lisp` ejecuta `cl-project` con `#p"{module}"` desde `phase`, remedido hoy en un directorio temporal—, la **fila de manifiestos** de [`data/languages.tsv`](../data/languages.tsv) ya nombra el andamiaje homologado (con guion, no subrayado) y la **guía** ya describe las **seis correcciones**, resumidas en la nota de completado del dato para que `new` las imprima. Falta la **comprobación de ciclo completo**: generar un módulo con `glot new` y pasar su `4a` con el encargo `scaffold`.

**EN:** **Status on 2026-09-30 (v1.6.1, in progress):** the **datum** is already changed —the `common-lisp` sequence runs `cl-project` with `#p"{module}"` from `phase`, re-measured today in a temporary directory—, the **manifest row** in [`data/languages.tsv`](../data/languages.tsv) now names the homologated scaffolding (hyphens, not underscores) and the **guide** already describes the **six corrections**, summarised in the datum's completion note so that `new` prints them. What remains is the **end-to-end check**: generate a module with `glot new` and run its `4a` with the `scaffold` request.

| Deuda | Qué la cierra / What closes it |
|-------|--------------------------------|
| La secuencia de `common-lisp` en [`data/init_sequences.tsv`](../data/init_sequences.tsv) ejecuta `quickproject:make-project`, que **no es el generador de la comunidad**: deja el módulo **plano** (`X.asd`, `package.lisp`, `X.lisp`, `README.md`, sin `src/` ni tests). Medido el 2026-09-29 al retomar `common-lisp` + `data_structures_basics`: el andamiaje quedó plano y hubo que **decidir a mano** dónde iban `src/`, los tests y el runner | Cambiar la secuencia a **`cl-project`**: `ros -e '(ql:quickload :cl-project :silent t)' -e '(cl-project:make-project #p"{module}" :depends-on nil)'`, con `phase` como directorio de trabajo. Medido el 2026-09-29 en `/tmp`: el generador crea **`{module}/`** como hijo del directorio de trabajo —que es justo el directorio del módulo, así que **no** hace falta `flat:`— y escribe `{module}.asd`, `README.org`, `README.markdown`, `.gitignore`, `src/main.lisp` y `tests/main.lisp`; su `.asd` ya sale con `defsystem`/`test-op` **a secas** y `:depends-on ("{module}" "rove")`. La función **exige un *pathname*** —con una cadena abre el depurador: `The value of CL-PROJECT::PATH is "demo_mod", which is not of type PATHNAME`—, así que el `#p` no es opcional. Requiere `ros install fukamachi/cl-project` en el toolchain; el alias personal `make-project-ros` (`~/.bashrc` → `~/.roswell/bin/make-project`) **no** puede ir en el dato, porque un alias de shell no existe en un shell no interactivo |
| Generado ya con `cl-project`, el andamiaje **no queda homologado**: nombra los archivos como la plantilla (`src/main.lisp`, `tests/main.lisp`), arrastra los **subrayados** de `{module}` al sistema y al paquete, depende de **`rove`** —que **no está instalado** aquí: medido, en la distribución de Quicklisp hay `fiveam` y `prove`, **no** `rove`— y **no escribe runner** | Aplicar, tras generar, las **seis correcciones** medidas el 2026-09-29 al dejar homologado `data_structures_basics` —que queda como **referencia**—: **1)** nombrar los archivos como el módulo y con guion —`{module}.asd` → `{modulo}.asd`, `src/main.lisp` → `src/{modulo}.lisp` y `tests/main.lisp` → `tests/{modulo}-test.lisp`—, porque `main` es el nombre de la **plantilla** y el subrayado no es la convención de Lisp (medido: **37 de las 48** bibliotecas instaladas llevan guion y **ninguna** subrayado; en el repo, el directorio `naive_sort/` → `naive-sort.asd`); **2)** el `.asd` con `defsystem`/`test-op` y `uiop:symbol-call` (el generador ya los escribe así: fue el pase **4b** el que los degradó a `asdf:defsystem`/`asdf:test-op` y a `symbol-call` sin paquete); **3)** el paquete con guion —`data-structures-basics`, y no `data_structures_basics`: son **símbolos distintos**, no dos formas del mismo nombre—; **4)** el sistema de pruebas sobre **`fiveam`**, como `numbers.asd` y `naive-sort.asd` —`:depends-on ("{modulo}" "fiveam")` y `:perform (test-op (op c) (uiop:symbol-call :{modulo}/tests :run-tests))`—; **5)** el paquete de pruebas `{modulo}/tests` con `:export #:run-tests` y un `run-tests` que llama a `run!` (como `naive-sort-test.lisp`), en lugar de `{module}/tests/main` con `rove`; y **6)** `run-tests.lisp`, que `cl-project` **no** genera y el comando de pruebas del catálogo exige (`asdf:load-asd` + `asdf:load-system :{modulo}/tests` + `{modulo}/tests:run-tests`, igual que `numbers` y `naive_sort`). Con las seis, `ros run --load run-tests.lisp --eval '(uiop:quit)'` compila sin avisos y la suite sale en verde. **Fuera de las seis**, por ser de otros pasos: los dos READMEs de la plantilla (`README.markdown`, `README.org`), que sustituye el `README.md` del paso 7; y, del runner **compartido**, el **código de salida** —una suite en rojo sale con `0` (medido en una copia desechable)— y el guardia del depurador —un error sin manejar **cuelga** la orden, porque `ros run` se traga `--disable-debugger`—, que afectan también a `naive_sort` y `numbers`. Alinear a la vez la fila de manifiestos de [`data/languages.tsv`](../data/languages.tsv) —hoy declara `{module}.asd`, `package.lisp` y `test/`, y medido que `glot` **nunca lee esa columna**: solo usa de la 4 a la 8— y la guía [`docs/core/00_Project_Initialization_Guide.md`](../../docs/core/00_Project_Initialization_Guide.md) |

#### ✅ Cerrada — la pagó la v1.5.0 / Closed — v1.5.0 paid it

**ES:** **Seis entradas**, **pagadas el 2026-09-28** (bloques C y D): las **dos** que midió el sprint de `c` + `data_structures_basics` el 2026-09-27 y las **cuatro** que midió el **recorrido completo del ciclo** en el laboratorio el 2026-09-28 (`~/glot-lab/cycle`, monorepo de pruebas con remotos locales) —el ciclo no decía cómo se integra el submódulo, su freno más útil (`pointer`) llevaba a perder el trabajo en silencio, el paso 8 estaba en el orden equivocado y `close` cerraba con el puntero atrás—. **No queda ninguna abierta** y los bloques C y D se cierran.

**EN:** **Six entries**, **paid on 2026-09-28** (blocks C and D): the **two** the 2026-09-27 `c` + `data_structures_basics` sprint measured and the **four** the **full cycle walkthrough** in the lab measured on 2026-09-28. **None is left open** and blocks C and D close.

| Deuda | Qué la cerró / What closed it |
|-------|--------------------------------|
| **Nadie avisaba del merge**: confirmado el paso 7, `glot` no decía que el trabajo del submódulo vive en `feat/{fase}/{módulo}` hasta que se fusiona en su `main`. El autor tenía que saberlo de memoria | **Resuelto el 2026-09-28**: al confirmar el paso **7** o el **8** con la rama del sprint sin integrar, `save` imprime el bloque de integración (`switch main`, `merge --no-ff`, `push origin main`) y el siguiente verbo |
| **El mensaje de `pointer` hacía perder el trabajo**: pedía `git -C {lang} switch main` —sin fusionar— y, seguido al pie de la letra, dejaba los seis commits del módulo fuera del puntero: `main` seguía siendo el de `origin/main` y `pointer` respondía `nothing` con salida `0`. Medido en el laboratorio | v1.5.0 — **Resuelto el 2026-09-28**: `pointer` **frena** si la rama del sprint tiene commits que el `main` del submódulo no tiene, lo comprueba **antes** de su atajo de idempotencia y da los comandos de integración en vez de un `switch` a secas |
| **El paso 8 estaba en el orden equivocado**: [`SPRINT.md`](SPRINT.md) lo listaba en la fase B, junto al `pointer`, y sus índices viven **dentro** del submódulo. Confirmarlo después dejaba el gitlink atrás y el ciclo necesitaba **dos** commits `update pointer` | v1.5.0 — **Resuelto el 2026-09-28**: el paso 8 pasa a la fase A, **antes** de la integración, con una sección propia para el merge (solo el autor) y otra con el paso a paso de cada verbo |
| **`close` no miraba el puntero**: con el gitlink apuntando a un commit anterior, `close` cerraba el módulo igual —medido: `status` decía `differs` y el roadmap pasaba a `🔄 1/2 (PHP)`— | v1.5.0 — **Resuelto el 2026-09-28**: `close` exige que el gitlink del monorepo apunte al `HEAD` del submódulo y nombra los dos commits y el remedio (`glot pointer` + `glot save 9`) |
| El paso `4b` dejaba el contrato **sin esqueletos**, así que el `4c` se bloqueaba al compilar: en Ada un `.ads` sin su `.adb` no construye, y en C el andamiaje no compilaba el objeto de producción ni declaraba la operación nueva. Medido el 2026-09-27 en el sprint de `c` + `data_structures_basics`: el delegado del `4c` **se detuvo con el bloqueo** y el stub hubo que añadirlo a mano; la v1.4.0 solo pudo mitigarlo admitiendo la **compilación sin enlace** | v1.5.0 — **Resuelto el 2026-09-28**: el encargo es **`contract_stub`** ([`contract_stub.prompt.md`](../prompts/contract_stub.prompt.md), `name: contract_stub`) y entrega, además del contrato, el **esqueleto de cada operación** con el retorno del indicador natural —tabla de formas por familia de lenguaje—, con la verificación exigiendo **compilación y enlace**. Renombrado a la vez en `data/models.tsv`, el **alias** de `data/commits.tsv` (`4b contract_stub`, con `4b` como forma estable), [`SPRINT.md`](SPRINT.md), [`CONTRACT.md`](CONTRACT.md), [`VALIDATION.md`](VALIDATION.md), [`README.md`](../README.md) y los encargos `scaffold`, `suite` y `fix`. La `suite` (`4c`) pasa a **consumir** los esqueletos y solo admite la **compilación sin enlace** como mitigación de un `4b` defectuoso. Con 22 casos nuevos del harness (847 → 869) |
| El paso de corrección usaba **`--causa`**, en español, mientras el resto del CLI usa inglés (`-n/--dry-run`, `-q/--quiet`, `--delegate`). Medido el 2026-09-27 | v1.5.0 — **Resuelto el 2026-09-28**: la opción pasa a **`--cause`** y **`--causa` se acepta como alias** (el ordinal `4b`/`4d` sigue siendo la forma estable del paso). Al día la ayuda larga y la del listado (`glot help save`), el mensaje de error (`falta el texto de --cause`), el encargo [`fix.prompt.md`](../prompts/fix.prompt.md), [`SPRINT.md`](SPRINT.md) y [`CONTRACT.md`](CONTRACT.md), con casos del harness para la forma larga, la pegada (`--cause=`), el alias y el texto ausente. De paso se corrigió la ayuda de `pointer`, que aún anunciaba la rama `chore/…-pointer` que la v1.3.0 retiró |

#### ✅ Cerrada — la pagó la v1.4.0 / Closed — v1.4.0 paid it

**ES:** Diecisiete entradas: las **quince medidas** —las cuatro que ya estaban aplazadas (bloque B), las ocho del sprint de `ada` + `data_structures_basics` del 2026-09-26 y las tres declaradas al revisar ese mismo trabajo (`verify`, el modelo de ramas de `pointer` y el runner)— más **dos hallazgos del 2026-09-27** (el `printf` de `close` y la tabla de módulos sin dueño). **Las diecisiete están pagadas** —dos por la v1.2.0, ocho por la v1.3.0 y siete por la v1.4.0, marcadas en la tabla y repetidas en *Pagada*—: **no queda ninguna abierta** y el **bloque B se cierra** con la v1.4.0.

**EN:** Seventeen entries: the **fifteen measured** ones —the four already postponed (block B), the eight from the 2026-09-26 `ada` + `data_structures_basics` sprint and the three declared when that same work was reviewed (`verify`, `pointer`'s branch model and the runner)— plus **two findings from 2026-09-27** (`close`'s `printf` and the ownerless module table). **All seventeen are paid** —two by v1.2.0, eight by v1.3.0 and seven by v1.4.0, marked in the table and repeated in *Paid*—: **none is left open** and **block B closes** with v1.4.0.

| Deuda | Qué la cierra / What closes it |
|-------|--------------------------------|
| ~~La **tabla de módulos** del roadmap (`| \`core.algorithms.x\` | 🔄 | 2/50 | …`) **no la actualiza nadie**: `close` solo toca el bloque de contadores, así que la tabla se quedó en `2/50` mientras el contador ya decía `3/50` (medido el 2026-09-27)~~ **— pagada en la v1.4.0; la fila se conserva como medición—** | Decidir si `close` mantiene **las dos vistas** o si la tabla se declara **vista manual** y se le quita el contador. **Resuelto el 2026-09-27**: se declara **vista manual** y **se le quita el contador** —la columna de lenguajes desaparece de las tablas de [`docs/ROADMAP.md`](../../docs/ROADMAP.md)—, con una nota que remite al **bloque de contadores**, que es el que lee `glot progress`; el harness comprueba que ninguna fila vuelva a llevar `X/50` |
| ~~El catálogo de pasos del sprint no tiene paso de **corrección** ni hay **registro de retrabajo**~~ **— pagada en la v1.3.0—**: un artefacto ya confirmado se arregla a mano, la causa (defecto de la especificación, del contrato o de la suite) no queda en ningún sitio, y el commit de `save` arrastra lo que haya en el árbol. Medido el 2026-09-26: en `data_structures_basics` (Ada) hubo que corregir el contrato (`4b`) y la suite (`4c`) **después** de confirmarlos, y `glot -n save 5` mostraría `git add -A` con los tres artefactos dentro de un solo commit de implementación | Decidir si es **paso propio** (fila en `data/commits.tsv`) o parte de `suite`, y dónde queda constancia de la corrección y de su causa |
| ~~Con la capa cargable, `use` hace el `cd` real en un **subproceso**: `glot use … \| tail -1` pierde el `cd`~~ **— pagada en la v1.4.0; la fila se conserva como medición—** (limitación de bash, no del verbo) | Nota en la **ayuda del verbo**, no un cambio de contrato. **Resuelto el 2026-09-27**: la ayuda de `use` lo avisa en los dos idiomas y con la salida sin capa (`cd "$(glot use …)"`), el mensaje final del verbo lo recuerda, [`CONTRACT.md`](CONTRACT.md) lo documenta y el harness comprueba la ayuda |
| ~~**Cinco lenguajes sin fila** en `data/toolchains.tsv` (`ada`, `common-lisp`, `rescript`, `rexx`, `scala`): `doctor` no comprueba su toolchain, así que un sprint en ellos no avisa de una herramienta ausente. Medido además `verify_commands: 14 de 50`~~ **— pagada en la v1.4.0—** | Filas con comando de versión **verificado** en el entorno. **Resuelto el 2026-09-27**: la suposición de que no se podían medir era falsa para cuatro de las cinco —`ada` (`alr --version` → `2.1`), `common-lisp` (`ros run -- --version` → `2.6`), `rexx` (`rexx -v` → `5.2`) y `scala` (`scalac -version` → `3.9`, y no `scala -version`, cuya primera versión es la del *runner*)—, y `rescript` queda como **excepción declarada** porque su toolchain no está instalada aquí |
| ~~La política de **CI por submódulo** no está definida~~ **— pagada en la v1.4.0—**: el workflow debe usar el comando del catálogo (no copiarlo) y decidir su convivencia con el acta de `docs/evidence/` | Decisión de diseño **documentada antes** de añadir workflows. **Resuelto el 2026-09-27**: la política está escrita en [`docs/WORKFLOW.md`](../../docs/WORKFLOW.md) —la CI del ciclo vive en el monorepo, llama a `glot test`/`glot verify` y **no copia** el comando; **comprueba y no firma** (el acta la firma el autor, y la CI no escribe en `docs/evidence/`) y el `ada/.github/workflows/tests.yml` que copia sus dos comandos queda como excepción declarada— |
| ~~**`new` no admite `-n/--dry-run`**~~ **— pagada en la v1.3.0—**, aunque la regla 12 de [`CONTRACT.md`](CONTRACT.md) obliga a que todo verbo que escribe lo admita. Medido el 2026-09-26: `glot new -n ada algorithms/data_structures_basics` → `opción desconocida: -n` | Implementarlo en `glot.sh` con su caso de harness, positiva y negativa. **Resuelto el 2026-09-27**: el dispatcher retira los flags globales de los argumentos del verbo, así que valen antes y **detrás** (`glot new -n …`, `glot save -n 4a …`), y la opción desconocida sigue dando `2` |
| ~~**El dato de secuencias no se valida**~~ **— pagada en la v1.3.0—**: `_glot_init_sequence` toma `$7` (respuestas) y `$8` (completado), así que una fila con 7 campos manda el completado a «respuestas» y lo **silencia**. Medido: 3 filas de Ada con 7 campos frente a 27 con 8; su nota de completado nunca se imprimía | Exigir **8 campos** por fila en el harness, órdenes contiguos y coherencia con la guía |
| ~~**El completado es informativo**~~ **— pagada en la v1.3.0—**: `glot new` lo imprime y jamás lo ejecuta ni lo comprueba. Medido: el `tests/alire.toml` de Ada quedó **sin** `[[depends-on]]`, `[[pins]] path='..'` ni `aunit` hasta aplicarlo a mano | Automatizarlo como comando cuando se pueda (Ada ya tiene sus dos `alr with`) y **comprobar** lo que siga siendo nota |
| ~~`doctor` **no ve la deriva repo → copia instalada**~~ **— pagada en la v1.4.0; la fila se conserva como medición—**: el P8 de la v1.1.0 detecta la copia retocada a mano, que es el caso raro. Medido: `install_stale: no` e `install_data: ok (384997851)` con el repo (3710 B) y la copia (3640 B) distintos. **Al medirlo de nuevo el 2026-09-27 se vio que la comparación con la fuente existía ya desde la v1.1.0**: lo que falla es otra cosa —`doctor` **funde las dos orillas** en un solo `install_stale` y llama vieja a una copia intacta cuando el clon se movió— | Comparar **las dos orillas** por separado: fuente del repo frente a copia instalada, con `install_stale: yes` y `glot install` como remedio. **Resuelto el 2026-09-27**: `install_copy:` (`ok`/`tweaked`) e `install_source_state:` (`ok`/`stale`/`moved`) —un origen movido **no** marca la copia como vieja—, el remedio por stderr y 14 casos del harness que montan una **fuente desechable** |
| ~~**No hay delegado de referencia documentado**~~ **— pagada en la v1.2.0; la fila se conserva como medición—**, y cada candidato trae su propia trampa. **Copilot CLI**: el encargo llega por **stdin** (`-p "$(cat)"` con Copilot CLI, no `-p` a secas) y el sandbox de `-C` deja fuera la especificación (raíz del monorepo) y el `gitdir` del submódulo (`.git/modules/<lang>`), así que hacen falta `--add-dir <raíz>` o `--allow-all-paths`. Medido: sin ellos, el delegado denegó leer `docs/core/algorithms/06_….md`, `git status` y `git submodule status`; con `--add-dir`, los tres funcionan. **`agy` (Antigravity CLI)**: en modo desatendido (`-p`) cualquier herramienta sin permiso se **auto-deniega** —no hay prompt— y su mensaje manda a `permissions.allow` de un `settings.json` que **el binario no lee** (no contiene la ruta `config/agy`); los permisos viven **por proyecto**, en `~/.gemini/config/projects/<id>.json`, con la clave anidada `permissionGrants.permissionGrants.allow` y reglas del tipo `command(<binario>)`. Hay **tres clases de permiso** y el mensaje de error **no nombra la que falta**: `command(<binario_y_subcomando>)`, `read_file(<ruta>)` y `write_file(<ruta>)` —la herramienta se llama `write_to_file` y el permiso `write_file`—, con `*` admitido como comodín; los ejemplos los trae el propio binario (`command(git status)`, `command(gh pr list)`, `read_file(*)`). Medido el 2026-09-26 con el encargo `contract` de `ballerina`: se abortó primero tras 36 pasos en `bal version` (`command(bal)` ausente, con `git`, `ls` y `find` pasando) y después en `write_to_file` para `…/data_structures_basics.bal`. El comando o el fichero exactos solo salen de la BD de conversaciones (`~/.gemini/antigravity-cli/conversations/*.db`, tabla `steps`) o del log (`--log-file`). Medido también: `permissions=<nil>` y `ApplyProjectPermissionGrants: no grants for project "CLI Project"` | Documentar la **línea de referencia por delegado** —comando, permisos y guardas— en [`CONTRACT.md`](CONTRACT.md) y [`VALIDATION.md`](VALIDATION.md): `--deny-tool="shell(git push)"` para Copilot CLI y la denegación equivalente para `agy`, diciendo además dónde se conceden sus permisos, sus **tres clases** (`command`, `read_file`, `write_file`) y si se conceden **por binario** —uno por lenguaje: `bal`, `nasm`, `alr`…— o con comodín |
| ~~**`glot` no exporta `GLOT_ROOT`**~~ **— pagada en la v1.2.0—**: solo lo lee (`_glot_repo_root`), así que un delegado no puede referenciar la raíz del monorepo sin escribir la ruta a mano | Exportarlo (siempre, o solo durante `prompt`/`ask`) |
| ~~El encargo **`suite` se bloquea cuando el contrato no genera código**~~ **— pagada en la v1.4.0; la fila se conserva como medición—**: dice «si el contrato no compila, detente», y en Ada un `.ads` sin `.adb` no construye, así que el 4c se detiene dos veces con un **falso positivo**: el contrato es válido, lo que falta es el **cuerpo** (paso 5). Medido: la suite se escribió a mano y se validó sin enlace con `gprbuild -c -cargs -gnatc` (rc `0`) | Separar «contrato inválido» de «lenguaje que necesita la implementación para enlazar», y admitir la comprobación **sin enlace** mientras falte el cuerpo, trasladando ejecución y contra-verificación al acta del paso 6. **Resuelto el 2026-09-27**: el encargo `suite` distingue el contrato **inválido** —eso detiene el paso— de «aún no enlaza» —eso no—, admite la **compilación sin enlace** (`gprbuild -c -cargs -gnatc`) mientras falte el cuerpo y traslada la ejecución y su contra-verificación al **acta del paso 6**; el paso 4c de [`SPRINT.md`](SPRINT.md) y el harness lo recogen |
| ~~La deriva guía ↔ dato **se comprueba, pero la completitud no**~~ **— pagada en la v1.3.0—**: el harness cruza la sección de secuencias con `init_sequences.tsv` en los dos sentidos, y eso solo prueba que **coinciden** — ambas partes pueden estar incompletas a la vez. Medido el 2026-09-26: la fila de Ada (guía y dato) daba dos comandos y omitía los dos `alr with` que hacen falta para que la suite se pueda ejecutar | Regla explícita: todo paso necesario para que el runner arranque va **como comando**, no como nota, en los dos sitios |
| ~~El **alcance de `verify` no coincide con el propósito del ciclo**~~ **— pagada en la v1.4.0; la fila se conserva como medición—**: la columna 5 de [`data/languages.tsv`](../data/languages.tsv) declara «sintaxis o formato», así que `verify` es un lint idiomático que **no** comprueba que la suite pase entera (eso es `test`) ni que no haya **valores codificados para aprobar** los casos —y `validate` (paso 6) revisa contrato, README, enlaces y cobertura, pero tampoco busca *hardcode*. **No es —ni debe ser— un SAST**: en el repositorio no hay ninguna mención a SAST ni a SonarQube, y proponer `gnatcheck`/`gnatprove` como verificador de Ada es análisis estático profundo, fuera de alcance. Medido el 2026-09-26 al revisar el sprint de Ada | Decidir y **documentar** el alcance real de `verify` (suite en verde + sin *hardcode* + lint idiomático), declarar el **análisis estático de seguridad como no-objetivo** explícito, y ajustar a ese alcance la ayuda del verbo, [`CONTRACT.md`](CONTRACT.md) y el paso 6 de [`SPRINT.md`](SPRINT.md) |
| ~~**`pointer` abre y publica una rama propia** para un cambio —el gitlink del submódulo— que **pertenece al trabajo en curso**~~ **— pagada en la v1.3.0; la fila se conserva como medición—**: crea `chore/{fase}/{módulo}-pointer` desde `main`, la publica con `push -u`, añade el puntero y deja el **estado del sprint** apuntando a la rama nueva. Obliga a cambiar de rama a mitad del cierre y a repetir el ciclo por cada módulo. Medido el 2026-09-26 al cerrar `ada` + `data_structures_basics`: el monorepo estaba en `main` con los datos del sprint todavía sin confirmar y el paso 8 habría abierto otra rama. El modelo está fijado en [`CONTRIBUTING.md`](../../docs/CONTRIBUTING.md) (líneas 154 y 168-170) y en el paso 8 de [`SPRINT.md`](SPRINT.md) | Decidir el modelo de ramas del cierre: que `pointer` trabaje sobre la **rama activa** (o sobre `main` cuando sea el caso), **sin crear ni publicar rama**, y ajustar a ese modelo [`SPRINT.md`](SPRINT.md), [`CONTRIBUTING.md`](../../docs/CONTRIBUTING.md) y la ayuda del verbo |
| ~~**El runner de pruebas se cae entre `scaffold` y `suite`**~~ **— pagada en la v1.3.0; la fila se conserva como medición—**: [`suite.prompt.md`](../prompts/suite.prompt.md) da por hecho que el paso `4a` «deja directorio de pruebas, **runner** y manifiesto», y a la vez dice que `suite` añade el runner «si el framework no incluye runner propio»; quien escribe el manifiesto en `4a` da por hecho que el runner lo trae el `4c`. **Resultó bloqueante**: medido el 2026-09-26 en `assembly` + `data_structures_basics`, el andamiaje dejó `Makefile` y `src/` con `test/run_tests.asm` **sin generar**, y `make build` se detuvo en el enlace (`ld: undefined reference to 'tests_failed'`) hasta escribirlo a mano. La guarda del manifiesto para el caso pendiente (`test -f test/run_tests.asm`) deja de proteger en cuanto el runner existe y falta el resto | Fijar la frontera **en un solo sitio**: o el runner es del `4a` y `suite` no lo toca, o el `4a` no lo crea y `suite` lo escribe siempre. Se decide en el paso 4 de [`SPRINT.md`](SPRINT.md) y se aplica a la vez en [`suite.prompt.md`](../prompts/suite.prompt.md) y [`scaffold.prompt.md`](../prompts/scaffold.prompt.md), con un caso de harness que compruebe que un lenguaje sin runner propio no puede quedarse sin él |

#### ✅ Pagada / Paid

**ES:** Se conserva como historial de **por qué** se cambió. El bloque A se cerró entero con la v1.1.0 el 2026-09-26; el detalle de cada decisión está en *Decisiones cerradas de la v1.1.0* y el cierre de la versión, en [`VERSIONS.md`](VERSIONS.md).

**EN:** Kept as a record of **why** each change happened. Block A closed entirely with v1.1.0 on 2026-09-26.

| Deuda | Cuándo se pagó / When it was paid |
|-------|-----------------------------------|
| El paso `4b` dejaba el contrato **sin esqueletos** y el `4c` se bloqueaba al compilar (el delegado del `4c` se detuvo con el bloqueo en el sprint de `c`, y el stub se añadió a mano) | v1.5.0 — **Resuelto el 2026-09-28**: el encargo es **`contract_stub`** y entrega el contrato **y el esqueleto de cada operación**, con la verificación exigiendo **compilación y enlace**; renombrado en `data/models.tsv`, el alias de `data/commits.tsv` y los encargos `scaffold`, `suite` y `fix` |
| El paso de corrección usaba **`--causa`** mientras el resto del CLI usa inglés | v1.5.0 — **Resuelto el 2026-09-28**: la opción es **`--cause`** con **`--causa` como alias**, con la ayuda, el mensaje de error, el encargo `fix` y [`SPRINT.md`](SPRINT.md) al día; de paso, la ayuda del listado de `pointer` deja de anunciar la rama `chore/…-pointer` que retiró la v1.3.0 |
| Hasta la v1.0.0 el `cd` no es real: se usa `cd "$(glot use …)"` | v1.0.0 (`install` + capa cargable) |
| El **estado del sprint es global** (XDG), sin clave de repositorio: dos monorepos comparten `lang/phase/module`, así que un sprint en un banco de pruebas pisa el del trabajo real. Medido el 2026-09-23 ejecutando un sprint completo en un laboratorio aparte, que hubo que aislar con `GLOT_STATE_DIR` | v1.0.0 (`install` + capa cargable): clave por raíz del monorepo |
| Los **encargos citan rutas y nombres del monorepo real** (`docs/core/00_Project_Initialization_Guide.md`, `AGENTS.md`, los módulos homologados del lenguaje y el nombre `yorche3/programming_languages` en prosa) y no comprueban que existan. Medido el 2026-09-23: en el laboratorio faltaban y hubo que añadirlas a mano | v1.0.0: raíz del monorepo como marcador del encargo y comprobación de fuentes |
| **La deriva de la copia se funde en un booleano**: hasta la v1.4.0 `install_stale` mezcla «la copia se retocó a mano» con «el clon avanzó», así que no dice **cuál** de las dos orillas cambió; y llama vieja a una copia intacta cuando el origen ya no está (medido el 2026-09-27 con el clon movido: `install_stale: yes` con la copia sin tocar) | v1.4.0 — **Resuelto el 2026-09-27**: `install_copy:` (`ok`/`tweaked`) e `install_source_state:` (`ok`/`stale`/`moved`), el remedio por stderr y el harness midiendo **cada orilla por separado** desde una fuente desechable |
| **La instalación congela los datos**: `install.meta` solo registra el `sha` de `glot.sh`, así que `doctor` no ve que la copia lleve `data/` o `prompts/` viejos (medido el 2026-09-25: la copia seguía diciendo `install_stale: no` con el comando de pruebas de Ada anterior) | v1.1.0 — que el `sha` cubra `data/` y `prompts/`, o que `doctor` informe la deriva de datos. **Resuelto el 2026-09-26** (P8): `install.meta` guarda `sha` (todo lo que viaja con la copia), `script_sha` y `data_sha`, y `doctor` informa `install_data: ok|stale`; una copia con el `data/` retocado deja de pasar por buena |
| El harness limpia `GLOT_ROOT` y `GLOT_TOOLCHAINS_FILE`, pero **no** `GLOT_STATE_DIR`: con esa variable exportada (laboratorio) falla la comprobación de desinstalado (medido el 2026-09-25) | v1.1.0 — añadir el `unset`. **Resuelto el 2026-09-26** (P5): el harness limpia `GLOT_STATE_DIR` y `GLOT_DATA_DIR`. Nota: al reproducirlo con `GLOT_STATE_DIR` exportada la suite ya salía en verde, porque desde la v1.0.0 el harness fija antes `GLOT_STATE_FILE`, que manda sobre el directorio; el `unset` se añade igualmente para que el aislamiento no dependa de ese orden |
| `docs-module` enumera las secciones del README de forma **cerrada** y quedó atrás respecto a la plantilla ampliada el 2026-09-25 (13 secciones) | v1.1.0 — remitir a «todas las secciones obligatorias de la plantilla». **Resuelto el 2026-09-26** (P9): el encargo remite a «todas las secciones obligatorias de `docs/README_Template.md`» y el harness comprueba que no vuelva a enumerarlas (cuenta cuántos títulos de la plantilla aparecen en el encargo) |
| La sección «Secuencias de varios pasos» de la guía de inicialización no la valida nadie: la incoherencia `test`/`tests` de Ada vivió ahí sin aviso (la tabla sí se compara con el catálogo). Medido el 2026-09-26 en el laboratorio: la secuencia de ReScript es **imposible** tal como está escrita (`npm install` sin `package.json`) y los layouts que genera la guía para F# y OCaml **no coinciden** con los módulos homologados | v1.1.0 — corregir la guía con la medición y ampliar la deriva del harness a esa sección. **Resuelto el 2026-09-26** (P5): el harness compara la sección, el marcador de secuencia de la tabla maestra y `init_sequences.tsv` en los dos sentidos, y la comprobación **encontró deriva el mismo día**: la guía decía que son **tres** los generadores que crean la carpeta y el dato declara **cuatro** (faltaba `common-lisp`; medido: `quickproject:make-project` crea el directorio del proyecto). La guía queda corregida |
| El catálogo de pasos del sprint no tiene paso de **corrección**: un artefacto de pytest versionado en un módulo se arregló a mano, fuera del flujo | v1.3.0 — **Resuelto el 2026-09-27**: paso propio (`4d`) con su fila en [`data/commits.tsv`](../data/commits.tsv), la **causa obligatoria** (`glot save 4d --causa "…"`) y el encargo [`fix.prompt.md`](../prompts/fix.prompt.md) |
| **La tabla de módulos del roadmap no la mantenía nadie**: `close` solo toca el bloque de contadores, así que la tabla se quedó en `2/50` mientras el contador ya decía `3/50` (medido el 2026-09-27) | v1.4.0 — **Resuelto el 2026-09-27**: se declara **vista manual** y **sin contador** —la columna de lenguajes desaparece—, con nota que remite al **bloque de contadores**, y el harness comprueba que ninguna fila vuelva a llevar `X/50` |
| El encargo **`suite` se bloqueaba con un falso positivo** cuando el lenguaje necesita el cuerpo para enlazar (en Ada un `.ads` sin `.adb` no construye): el contrato era válido y lo que faltaba era la implementación (paso 5) | v1.4.0 — **Resuelto el 2026-09-27**: contrato **inválido** (detiene) ≠ «aún no enlaza» (no detiene); **compilación sin enlace** mientras falte el cuerpo y ejecución trasladada al **acta del paso 6** |
| Con la capa cargable, `use` hace el `cd` real en un **subproceso**: `glot use … \| tail -1` pierde el `cd` (limitación de bash, no del verbo) | v1.4.0 — **Resuelto el 2026-09-27**: la ayuda de `use` lo dice (con el `cd "$(glot use …)"` para cuando no hay capa), el mensaje final del verbo lo recuerda, [`CONTRACT.md`](CONTRACT.md) lo documenta y el harness comprueba la ayuda |
| Cinco lenguajes no tienen fila en `data/toolchains.tsv` (ada, common-lisp, rescript, rexx, scala): `doctor` no comprueba su toolchain, así que un sprint en ellos no avisa de una herramienta ausente | v1.4.0 — **Resuelto el 2026-09-27**: cuatro filas **medidas** (`ada` → `2.1`, `common-lisp` → `2.6`, `rexx` → `5.2`, `scala` → `3.9`); `rescript` queda como excepción declarada porque su toolchain no está instalada aquí |
| La política de **CI por submódulo** no estaba definida: el workflow debe usar el comando del catálogo (no copiarlo) y hay que decidir si convive con el acta de `docs/evidence/`, que vive en el monorepo | v1.4.0 — **Resuelto el 2026-09-27**: la política vive en [`docs/WORKFLOW.md`](../../docs/WORKFLOW.md); la CI del ciclo llama a los verbos del catálogo, **comprueba y no firma**, y el workflow de `ada` que copia sus comandos queda como excepción declarada |
| La **inicialización multi-paso** no está en el catálogo: los lenguajes que necesitan dos o más comandos (Ada, C#, F#, Haxe, ReScript, Ruby…) aparecen como `deferred`/`manual` y `glot new` no ejecuta ni imprime esos comandos. Medido el 2026-09-25: `glot -n new ada algorithms/data_structures` responde `sin inicializador validado… skipped` y remite a `glot prompt scaffold`, sin listar `alr init --lib` + `alr init --bin tests`, que solo están en la guía de inicialización. **Medición del 2026-09-26** (tabla abajo): Ada, C#, F#, Groovy y Kotlin se automatizan **sin interacción**; V, Java, OCaml, ReScript, Python, Clojure, Nim y C++ se quedan manuales | v1.1.0 — que el catálogo exprese la secuencia, que `new` la imprima y, si se acuerda, la ejecute **solo** en los casos no interactivos. **Resuelto el 2026-09-26** (P3/P4): el dato es [`data/init_sequences.tsv`](../data/init_sequences.tsv) (18 lenguajes, 28 pasos), `new` imprime el plan con `-n` y lo ejecuta en orden —con `expect` donde se midió que hace falta—, y la columna 7 del catálogo queda como **comando único** |
| **Los encargos no se descubren**: no hay verbo ni alias para ellos y no aparecen en el autocompletado, así que `glot suite` devuelve `2` por verbo desconocido cuando lo que se quiere es `glot prompt suite`. Medido el 2026-09-25 | v1.1.0 — completar `glot prompt <TAB>` con los seis encargos y que el verbo desconocido sugiera el encargo homónimo. **Resuelto el 2026-09-26** (P7): el autocompletado ya listaba los encargos en vivo desde el registro (ahora siete), y `glot suite` responde `2` con `quizá buscabas / maybe you meant: glot prompt suite`; el harness lo comprueba con el encargo real y con un nombre con ruta |
| El encargo `suite` **no define los contratos idiomáticos**: la especificación da los nombres y la semántica, pero no el **tipo nuevo** del lenguaje ni las firmas, así que quien escribe la suite tiene que inventar la API antes de que exista la implementación. Medido el 2026-09-25 escribiendo `data_structures_basics` en Ada | v1.1.0 — que el encargo exija declarar el tipo nuevo, el `init` homologado y el dominio de valores antes de escribir la suite. **Resuelto el 2026-09-26** (P6): el tipo nuevo y las firmas son el paso `4b` ([`contract_stub.prompt.md`](../prompts/contract_stub.prompt.md), entonces `contract.prompt.md`), con el indicador natural del lenguaje exigido; la suite los **consume** y se detiene si faltan |
| El **contrato no tiene paso propio** y acaba escrito dentro de `4b`: el encargo `suite` prohíbe tocar `src/`, pero sin contrato previo la suite no compila, así que el sprint declaró el contrato de `data_structures_basics` fuera de su paso. El orden natural —contrato primero, suite después— no está ni en el catálogo de commits ni en la decisión «Paso 4 en dos commits» de la v0.9.0. Medido el 2026-09-25 con `data_structures_basics` en Ada | v1.1.0 — dar al contrato su propio paso antes de la suite (o incluirlo en `4a`), con fila propia en `data/commits.tsv`, y **un commit por artefacto** (nunca varios mensajes en un solo commit): el historial del sprint se lee como se trabaja. **Resuelto el 2026-09-26** (P6): el contrato es el paso `4b` con el encargo `contract` y la suite se desplaza a `4c` |
| **No hay delegado de referencia documentado** (medición completa en la tabla de abajo): cada CLI trae su trampa —`-p "$(cat)"` por stdin y `--add-dir` por el sandbox en Copilot CLI; permisos **por proyecto** y auto-denia en `agy`—, así que no se podía usar el ciclo con un delegado real sin descubrirlo a golpes | v1.2.0 — **Resuelto el 2026-09-27**: los dos delegados con nombre (`GLOT_DELEGATE_COP` y `GLOT_DELEGATE_AGY`), su elección con `--delegate`, los marcadores `{root}`/`{module_dir}` para que la línea no lleve rutas del autor, y la línea de referencia con sus permisos en [`CONTRACT.md`](CONTRACT.md) y [`VALIDATION.md`](VALIDATION.md) |
| **`glot` no exporta `GLOT_ROOT`**: solo lo lee (`_glot_repo_root`), así que un delegado no podía referenciar la raíz del monorepo sin escribir la ruta a mano | v1.2.0 — **Resuelto el 2026-09-27**: `ask` exporta `GLOT_ROOT` y `GLOT_MODULE_DIR` —los del **encargo**, resueltos como su cabecera— antes de lanzar el delegado |
| El **runner de pruebas** estaba en los dos sitios a la vez —el `4a` lo daba por hecho y el `4c` lo añadía «si el framework no trae»—, y así se quedó sin escribir en `assembly` (`make build` se paró en el enlace) | v1.3.0 — **Resuelto el 2026-09-27**: el runner es del **`4a`** (lo deja arrancando sin casos, y lo escribe si el framework no lo trae) y la **suite no lo crea** (si falta o no arranca, se detiene). En [`scaffold.prompt.md`](../prompts/scaffold.prompt.md), [`suite.prompt.md`](../prompts/suite.prompt.md) y el paso 4 de [`SPRINT.md`](SPRINT.md), con **las dos mitades** comprobadas por el harness y un solo vocabulario («ejecutable de ejemplo» ya no es «runner») |
| El **dato de secuencias no se validaba**: una fila de 7 campos mandaba el completado a «respuestas» y lo **silenciaba** (3 filas de Ada frente a 27 con 8) | v1.3.0 — **Resuelto el 2026-09-27**: el harness exige **8 columnas** por fila, **órdenes contiguos** por lenguaje y que la **columna 8 nunca quede vacía**, con prueba negativa que confirma que un hueco se detecta |
| El **completado era informativo**: se imprimía dentro del bucle de pasos y la salida de los comandos se lo comía (el `tests/alire.toml` de Ada quedó sin `[[depends-on]]`, `[[pins]]` ni `aunit` hasta aplicarlo a mano) | v1.3.0 — **Resuelto el 2026-09-27**: `new` lo imprime **en un solo bloque al final** —también en `-n`—, numerado por su paso, y un caso del harness con **dato inyectado** comprueba que llega a stderr |
| La deriva guía ↔ dato **se comprobaba, pero no la completitud**: las dos partes podían coincidir y faltar un paso igual | v1.3.0 — **Resuelto el 2026-09-27**: regla explícita en [`data/README.md`](../data/README.md) —todo paso necesario para que el **runner arranque** va como **comando** (columna 5), no como nota—, y la columna 8 queda para lo que **no** es un comando de shell |
| **`new` no admitía `-n/--dry-run`** y `save -n 4a` tomaba el flag por el paso, aunque la regla 12 de [`CONTRACT.md`](CONTRACT.md) obliga a que todo verbo que escribe lo admita (medido el 2026-09-26) | v1.3.0 — **Resuelto el 2026-09-27**: el dispatcher retira los flags globales de los argumentos del verbo, así que valen antes y **detrás** del verbo (`glot new -n …`, `glot save -n 4a …`), con la opción desconocida devolviendo `2` como antes. Regla escrita en [`CONTRACT.md`](CONTRACT.md) y casos en el harness (positivo, `--dry-run` y negativo) |
| No había **paso de corrección** ni **registro de retrabajo**: un artefacto ya confirmado se arreglaba a mano, la causa no quedaba en ningún sitio y el commit de `save` habría arrastrado los tres artefactos en uno solo (medido el 2026-09-26 en Ada: contrato `4b` y suite `4c` corregidos después de confirmarlos) | v1.3.0 — **Resuelto el 2026-09-27**: paso **`4d`** con alias `fix` en [`commits.tsv`](../data/commits.tsv) y encargo versionado ([`fix.prompt.md`](../prompts/fix.prompt.md), perfil `balanced`); `save` acepta `--causa "<texto>"`, **obligatoria** en ese paso, y la escribe como **segundo `-m`** del commit: qué se corrigió y por qué. `SPRINT.md` y [`CONTRACT.md`](CONTRACT.md) al día, con casos en el harness (sin causa `2`, con causa el plan con los dos `-m`, y el alias `fix`) |
| **`close` pegaba la marca al id** cuando el id mide **38 caracteres o más**: con `printf '%-38s%s'` no quedaba espacio, y una línea del bloque de contadores con el id pegado se descartaba **en silencio**, así que el módulo desaparecía de `modules`, `use` y `progress`. Medido el 2026-09-27: `core.algorithms.data_structures_basics🔄 3/50` (id de 38) dejó de ofrecerse `data_structures_basics` | v1.3.0 — **Resuelto el 2026-09-27**: el separador va **dentro** del relleno (`'%-38s%s'` → `"$id "`) y el catálogo **avisa** de la línea que no entiende en vez de saltarla. La línea real del roadmap quedó reparada, y el harness cubre las tres cosas (el aviso, que el módulo ilegible no se cuele y que el legible entre) |
| El **alcance de `verify` no coincidía con el propósito del ciclo**: la columna 5 declaraba «sintaxis o formato», así que era un *lint* que no comprobaba la suite entera ni los valores codificados para aprobar, mientras `validate` tampoco buscaba el *hardcode* (medido el 2026-09-26 al revisar el sprint de Ada) | v1.4.0 — **Resuelto el 2026-09-27**: el alcance está escrito y repartido en [`CONTRACT.md`](CONTRACT.md) (tabla *Alcance de la capa*) y el paso 6 de [`SPRINT.md`](SPRINT.md): `test` la suite entera, `verify` el *lint*, `validate` el ***hardcode*** —que ahora pide su encargo— y la revisión humana lo cualitativo. El **SAST queda declarado no-objetivo** (nada de `gnatcheck`/`gnatprove` ni SonarQube) y la columna 5 lo dice. Con 11 casos de harness |
| **`pointer` abría y publicaba una rama propia** para el gitlink, que pertenece al cierre en curso: obligaba a cambiar de rama a mitad del cierre y a repetir el ciclo por cada módulo | v1.3.0 — **Resuelto el 2026-09-27**: `pointer` trabaja sobre la **rama activa**, **sin crear ni publicar rama** ni tocar el estado del sprint, y como no cambia de rama ya **no bloquea por trabajo sin confirmar** (solo añade el gitlink; `save 9` decide qué entra). Actualizados [`SPRINT.md`](SPRINT.md), [`CONTRACT.md`](CONTRACT.md), [`INTERNALS.md`](INTERNALS.md), [`CONTRIBUTING.md`](../../docs/CONTRIBUTING.md) y la ayuda del verbo, con el harness comprobando que la rama no cambia y que no aparece ninguna `chore/…-pointer` |

**ES:** La deuda se reparte en **dos bloques** para que la v1.1.0 no nazca cargada. Abre la versión cuando `core.algorithms.data_structures_basics` y `core.algorithms.data_structures_advanced` cierren `50/50`.

**EN:** The debt is split into **two blocks** so that v1.1.0 does not start overloaded. The version opens when `core.algorithms.data_structures_basics` and `core.algorithms.data_structures_advanced` reach `50/50`.

- **✅ Bloque A — entregado en la v1.1.0 (8 entradas, cerrada el 2026-09-26).** Era lo que **desbloquea el uso diario**: la secuencia de inicialización en el catálogo; el paso propio del contrato antes de la suite y el contrato idiomático; los encargos descubribles desde `glot prompt`; la deriva de datos en `install.meta`/`doctor`; el `unset GLOT_STATE_DIR` del harness; la validación de «Secuencias de varios pasos» con la corrección medida; y `docs-module` remitiendo a la plantilla vigente. El cierre está en [`VERSIONS.md`](VERSIONS.md).
- **✅ Bloque B — cerrado en la v1.4.0 (17 de 17 entradas).** La v1.2.0 entregó los **dos delegados** y `GLOT_ROOT`; la v1.3.0 pagó el **paso 4**, el **paso de corrección** (`4d`), el **modelo de ramas de `pointer`** y el **`printf` de `close`**; la v1.4.0 ha pagado el **alcance de `verify`**, la **deriva repo→copia**, el **`cd` en tubería**, la **política de CI**, las **filas medibles de `toolchains.tsv`**, la **tabla de módulos** (vista manual sin contador) y la **`suite` sin falso positivo**. No queda deuda de este bloque.
- **✅ Bloques C y D — cerrados en la v1.5.0 (6 de 6 entradas, el 2026-09-28).** El bloque C son las dos que midió el sprint de `c` + `data_structures_basics` el 2026-09-27 —el contrato como **`contract_stub`** y el paso de corrección con **`--cause`**—; el bloque D, las cuatro que midió el **recorrido completo del ciclo** en el laboratorio el 2026-09-28 —el aviso de integración del submódulo, el `pointer` que frenaba mal, el orden del paso 8 y el `close` que no miraba el puntero—. No queda deuda de estos bloques.

**ES:** El bloque A pagado y la verificación de cada paso están en *Decisiones cerradas de la v1.1.0* (más abajo) y el cierre de la versión, en [`VERSIONS.md`](VERSIONS.md). **No hay fichero de plan aparte**: la deuda, las mediciones y las decisiones de cada versión viven en esta misma página —la tabla de *Deuda técnica*, la sección *Inicialización multi-paso* y las *Decisiones cerradas de la vX.Y.Z*—, que es lo que un `PLAN_*.md` duplicaba y dejaba en enlaces rotos.

**EN:** The paid block A and each step's verification are in *Closed decisions for v1.1.0* (below) and the version closure in [`VERSIONS.md`](VERSIONS.md). **There is no separate plan file**: the debt, the measurements and each version's decisions live on this very page —the *Technical debt* table, the *Multi-step initialisation* section and the *Closed decisions for vX.Y.Z* sections—, which is what a `PLAN_*.md` used to duplicate and leave behind as broken links.

**ES:** Criterio del reparto: entra en la v1.1.0 lo que **impide cerrar un sprint** o lo que hace que `doctor`/`new` informen mal; se aplaza lo que tiene camino alternativo, exige una medición que hoy no se puede hacer (toolchain ausente) o es una decisión de diseño pendiente.

**EN:** Split rule: v1.1.0 takes what **blocks closing a sprint** or makes `doctor`/`new` report wrongly; the rest is postponed when a workaround exists, when it needs a measurement that cannot be taken today (missing toolchain) or when it is a pending design decision.

**ES:** Pagadas: los commits a mano se acabaron en la v0.9.0 (`save`), el puntero del submódulo dejó de actualizarse a mano en la v0.12.0 (`pointer` prepara y `save 9` confirma), y desde el 2026-09-25 el harness aísla el `PATH` del `HOME` desechable para no depender de una instalación real de `glot`.

**EN:** Paid: hand-made commits ended in v0.9.0 (`save`).

#### 🧪 Inicialización multi-paso: medición del 2026-09-26 / Multi-step initialisation measurement

**ES:** Cada secuencia se ejecutó **de verdad** en `~/glot-lab/init-lab/`, fuera del monorepo y de los submódulos, y el resultado se comparó —sin tocarlos— con el módulo homologado `naive_sort` del repo de cada lenguaje. `✅` no interactivo y layout coincidente · `⚠️` funciona con matices · `❌` no se puede automatizar así.

**EN:** Every sequence was **actually run** in `~/glot-lab/init-lab/`, outside the monorepo and the submodules, and the result was compared —without touching them— against the `naive_sort` homologated module in each language repo. `✅` non-interactive and matching layout · `⚠️` works with caveats · `❌` cannot be automated this way.

| Lenguaje | Secuencia medida | Interactivo | Layout homologado | Normalización que falta |
|---|---|:--:|:--:|---|
| Ada | `alr -n init --lib --in-place {module}` + `alr -n init --bin tests` (**desde la carpeta del módulo**, que `use` ya creó) | ✅ | ✅ | Licencia (`GPL-3.0-or-later`; el default es `MIT OR Apache-2.0 WITH LLVM-exception`) y `tests/alire.toml`: `description`, `[[depends-on]]`, `[[pins]] path='..'`, `aunit`. **Sin `--in-place` el crate sale anidado** (`{module}/{module}/`), que es el choque con la carpeta que crea `use` |
| C# | `dotnet new sln/classlib/xunit` + `dotnet sln add` (4 comandos) | ✅ | ✅ (`.slnx`) | `<ProjectReference>` al proyecto de `src` (el generador no lo añade), borrar `Class1.cs`/`UnitTest1.cs`, añadir `.gitignore` |
| F# | igual que C# con `-lang F#` | ✅ | ❌ | La guía propone `-o src/{Module}` (anidado) y el repo es **plano** (`src/{Module}.fsproj`); ídem C# (referencia, plantillas por defecto, `.gitignore`) |
| Haxe | `mkdir -p src test` + `haxelib install utest` | ✅ | n/a | `build.hxml` y `RunTests.hx` son contenido del sprint, no inicialización |
| ReScript | la guía dice `mkdir -p src test` + `npm install` | ❌ | ❌ | `npm install` **falla** (`ENOENT package.json`): el manifiesto va primero; la secuencia de la guía es inviable |
| Ruby | `mkdir -p src test` + `bundle init` + `bundle install` | ✅ | ✅ | El `Gemfile` nace sin `rspec`: añadirlo y crear `.rspec` |
| V | `v init --lib` (descripción, versión, licencia) | ✅ con `expect` | ❌ | Con `expect` concluye y genera **biblioteca**; crea `{m}.v` en raíz, `tests/`, `.editorconfig`, `.gitattributes` y un **`git init` anidado** (que hay que quitar). **R1/R3: se usa y se completa**; el módulo homologado (`src/{m}.v` + `test/`) se actualiza al retomar V (R6) |
| Groovy | `gradle init --type groovy-library --dsl groovy --project-name {m} --package {m} --use-defaults` | ✅ | ✅ (`lib/`) | Borrar `Library.groovy`/`LibraryTest.groovy` |
| Kotlin | ídem con `--type kotlin-library --dsl kotlin … --no-split-project` | ✅ | ✅ (plano) | Borrar `Library.kt`/`LibraryTest.kt` |
| Java | `mvn archetype:generate … -DinteractiveMode=false` | ✅ | ❌ | Genera carpeta anidada, paquete `com.example`, `App`/`AppTest` y otro JUnit; el repo es plano, `com.programminglanguages`, JUnit 5.11.3 |
| OCaml | `dune init proj {module}` | ✅ | ✅ (`lib/`) | **v1.7.4**: el generador corre desde la **fase** porque crea él mismo la carpeta del módulo; los cuatro módulos usan el layout generado —`lib/`, `bin/`, `test/`, `dune-project` con `lang 3.24` y `{module}.opam`— y las suites van a `test_<módulo>[_<aspecto>].ml` |
| Perl | `mkdir -p lib test` | ✅ | ✅ (`lib/`) | **v1.7.6**: el generador `module-starter` se retira —producía `Makefile.PL`, `lib/{module}.pm` y `t/`, que no es el layout homologado—; los cuatro módulos se crean a mano, con `lib/` para el código y `test/` para las suites, y el runner es `prove --ext=.pl test/` |
| Python | `uv init --lib` (`uv` 0.12.19 instalado) | ✅ | ❌ | Genera **biblioteca** (`.gitignore`, `.python-version`, `README.md`, `pyproject.toml`, `src/{paquete}/__init__.py`, `py.typed`, backend `uv_build`). **R1: se usa y se completa** (`conftest.py`, `tests/`, configuración de pytest; el runner pasa a `uv run pytest`). Módulo homologado a actualizar (R6) |
| Clojure | `clojure -Sdeps '{:deps {io.github.seancorfield/deps-new {:git/tag "v0.9.0" :git/sha "da2f764f…"}}}' -Tnew create :template lib :name {m} :target-dir {m}` | ✅ | ✅ | El comando del catálogo (`clojure -T:build new`) es **inválido**: el `build.clj` del repo no tiene tarea `new`. Con `deps-new` el layout coincide (`src/{m}/{m}.clj`, `test/`, `build.clj`, `deps.edn`) y `clojure -T:build test` corre (falla solo por el test de plantilla, que el sprint sustituye) |
| Nim | `nimble init` (tipo de paquete, versión, descripción, licencia y versión mínima de Nim) | ✅ con `expect` | ❌ | **R1: se usa** (`library` + Enter) y se completa: mover `src/{m}/{m}.nim`→`src/{m}.nim`, `tests/`→`test/` y añadir la `task test` del `.nimble`. Módulo homologado a actualizar (R6) |
| C++ | — (Bazel escrito a mano) | n/a | ✅ por construcción | No hay generador: `MODULE.bazel`, `WORKSPACE`, `BUILD` y `.bazelversion` son del esqueleto manual |

**ES:** Política de inicialización cerrada el 2026-09-26 (sustituye al criterio anterior de «solo si el layout coincide»):

- **R1** — Se usa la herramienta del ecosistema **instalada** (las versiones de WSL son el estándar nuevo) **aunque su salida difiera** de la convención anterior; lo que falte (carpetas, manifiesto, configuración del runner) se completa a mano, como haría un desarrollador. `glot` solo **automatiza ejecutar comandos**.
- **R2** — Se descarta la herramienta cuyo esqueleto es para una **aplicación** y no para una biblioteca.
- **R3** — Se acepta la herramienta que añada documentos o carpetas extra que no alejen del proyecto de biblioteca.
- **R4** — La **herramienta de construcción** puede cambiar a la más usada del lenguaje (Make, CMake, meson…).
- **R5** — Decide el **uso y la aceptación de la comunidad** del lenguaje.
- **R6** — Si la herramienta impone otra estructura, **el módulo homologado se actualiza** al retomar ese lenguaje; es deuda declarada, no trabajo de esta versión.

**ES:** Reparto resultante: **33 `tool` · 17 `manual` · 0 `deferred`**. Pasan a `tool` doce lenguajes: los seis que estaban `deferred` (`ada`, `groovy`, `kotlin`, `clojure`, `nim`, `python`) y seis que estaban `manual` (`julia`, `vala`, `perl`, `common-lisp`, `racket`, `v`). `cpp` queda `manual` (sin generador) y `java` **baja a `manual`** por **R2** (el arquetipo `quickstart` trae `main`: es aplicación, no biblioteca). Con R6, hay que **actualizar el módulo homologado** de `fsharp`, `nim`, `python`, `julia`, `vala`, `perl`, `common-lisp`, `racket` y `v` cuando se retomen. **`perl` vuelve a `manual`** en la v1.7.6: el generador se retira y los cuatro módulos se crean con `mkdir -p lib test` (`lib/` para el código y `test/` para las suites).

**EN:** Policy closed on 2026-09-26 (it replaces the earlier “only if the layout matches” rule): **R1** use the **installed** ecosystem tool even when its output differs, completing what is missing by hand; **R2** reject tools whose skeleton is an **application**; **R3** accept extra docs or folders that keep the library project intact; **R4** the build tool may move to the language's most used one; **R5** community acceptance decides; **R6** when the tool imposes another structure, **the homologated module is updated** when that language is retaken. Result: **33 `tool` · 17 `manual` · 0 `deferred`**.

**ES:** Herramientas instaladas el 2026-09-26 para poder medir: `uv 0.12.19` (`~/.local/bin`), `Module::Starter 1.82` (`~/perl5`; su `bin` y `PERL5LIB` son parte de la normalización de Perl) y `quickproject` mediante el quicklisp ya configurado de `ros`; desde el **2026-09-29** también **`cl-project`** (`ros install fukamachi/cl-project`), que sustituyó a `quickproject` en la secuencia de `common-lisp` (v1.6.1). `expect 5.45.4` conduce los interactivos (`nim`, `v`). La tabla de decisión completa —lenguaje a lenguaje, con la normalización y si el módulo homologado hay que actualizarlo— es la de *Inicialización multi-paso: medición del 2026-09-26*, unas líneas más arriba en esta página.

**EN:** Tools installed on 2026-09-26 so the measurement could be taken: `uv 0.12.19`, `Module::Starter 1.82` and `quickproject` through the already-configured `ros` quicklisp; since **2026-09-29** also **`cl-project`** (`ros install fukamachi/cl-project`), which replaced `quickproject` in the `common-lisp` sequence (v1.6.1). `expect 5.45.4` drives the interactive ones. The full decision table —language by language, with the normalisation and whether the homologated module must be updated— is the one in *Multi-step initialisation: 2026-09-26 measurement*, a few lines above on this page.

#### 📍 Dónde queda el autor: `use`, `new` y la carpeta del módulo / Where the author ends up

**ES:** `use` **crea y devuelve la carpeta del módulo** (`{lang}/core/{fase}/{módulo}`) y la capa cargable hace el `cd` real hasta ahí; `new` ejecuta su comando **dentro de esa carpeta** y en un subproceso, así que **no mueve al autor**: sigue donde lo dejó `use`, que es donde vive el proyecto y donde `git` funciona (el submódulo es el repositorio).

**EN:** `use` **creates and prints the module folder** (`{lang}/core/{phase}/{module}`) and the loadable layer performs the real `cd` there; `new` runs its command **inside that folder** in a subshell, so it **does not move the author**: they stay where `use` left them, which is where the project lives and where `git` works (the submodule is the repository).

**ES:** Consecuencia para el catálogo multi-paso: **no hace falta cambiar `use`**. Lo que la secuencia necesita es declarar **el directorio de trabajo de cada paso**, que en todos los casos medidos es la carpeta del módulo:

1. los comandos que crean carpeta por su cuenta van con **`--in-place`** (Ada) o admiten destino explícito (`-o` en C#/F#, `:target-dir` en Clojure);
2. los que deben correr dentro del proyecto (Ada `--bin tests`, `dotnet sln add`, `bundle install`) ya están en esa carpeta.

Y la alternativa de «volver a `{fase}`» no aporta nada: desde `{módulo}` funcionan igual `git add`, `glot save`, `glot test` y la suite, porque el estado del sprint y el repo del submódulo **no dependen del `cwd`**. Se deja el comportamiento actual —el autor termina dentro del proyecto— y se documenta en la ayuda del verbo.

**EN:** Multi-step catalogue consequence: **`use` does not need to change**. The sequence must declare **each step's working directory**, which in every measured case is the module folder: (1) commands that create the folder themselves run with **`--in-place`** (Ada) or accept an explicit target (`-o` in C#/F#, `:target-dir` in Clojure); (2) commands that must run inside the project (Ada `--bin tests`, `dotnet sln add`, `bundle install`) are already there. The “return to `{phase}`” alternative adds nothing: from `{module}`, `git add`, `glot save`, `glot test` and the suite all work, because sprint state and the submodule repo **do not depend on the `cwd`**. Current behaviour stays —the author ends inside the project— and it is documented in the verb's help.

---

## 🤝 Reparto de responsabilidades: script y agente / Script and agent split

**ES:** `glot` es el **orquestador**: resuelve catálogo y estado, ejecuta los comandos de terminal (git, ramas, inicialización, tests, lint), captura las **salidas reales** y prepara el encargo. La parte documental (generar o modificar READMEs, checklist y roadmap) la ejecuta el **agente de VS Code**, porque requiere validación y criterio. La delegación se diseña como estrategia enchufable: por defecto el encargo se imprime en `stdout` (listo para pegar en el chat) y, si el entorno lo permite, se envía a un comando definido en `GLOT_DELEGATE`. Comprobado en este entorno: `code chat` **no está disponible** (el CLI remoto pasa `chat` a Electron) y `code agent` responde `The 'agent' command is not supported by the remote CLI`, así que el valor por defecto es imprimir.

**EN:** `glot` is the **orchestrator**: it resolves catalog and state, runs terminal commands (git, branches, initialization, tests, lint), captures **real outputs** and prepares the request. The documentation part (creating or modifying READMEs, checklist and roadmap) is executed by the **VS Code agent**, because it needs validation and judgement. Delegation is a pluggable strategy: by default the request is printed to `stdout` (ready to paste into the chat) and, when the environment allows it, it is piped to a command set in `GLOT_DELEGATE`. Verified in this environment: `code chat` is **not available** and `code agent` answers `The 'agent' command is not supported by the remote CLI`, so the default is printing.

La política del validador automático (invocación, modelo y coste, advertencias) está en [`VALIDATION.md`](VALIDATION.md).

---

### Decisiones cerradas de la v0.9.0 / Closed decisions for v0.9.0

**ES:** Las decisiones que la L5 tenía abiertas se resolvieron el 2026-09-22, antes de escribir código.

**EN:** The decisions L5 had pending were resolved on 2026-09-22, before writing any code.

| Tema | Decisión |
|------|----------|
| `new` y `scaffold` | **No hay verbo nuevo**: `new` es el verbo del script, con dos modos (`tool` ejecuta la herramienta, `manual` construye el esqueleto). `scaffold` sigue siendo el **encargo de IA** que ajusta lo que exige leer la especificación |
| Datos del inicializador | La leyenda de la guía (✅ verificado · 🔧 ecosistema · ✍️ manual) se **recupera como dato**: tipo, comando y normalización son columnas del catálogo, verificadas ejecutando cada inicializador en un directorio temporal y con la entrada cerrada. **Un caso que no se pudo verificar no se añade** |
| Alcance de `new` | Esqueleto y normalización, **sin la suite**: las pruebas son del encargo `suite` (paso 4c). El directorio del módulo lo prepara `use`; `new` no lo inventa y no pisa contenido existente |
| Paso 4 en tres commits | `4a` esqueleto (`chore({phase}): add scaffold for {module}`), `4b` contrato (`chore({phase}): add contract for {module}`) y `4c` suite (`chore({phase}): add suite for {module}`). Al insertar un paso **en medio**, los siguientes se recorren (v1.1.0) |
| `save` | El mensaje sale del **catálogo de commits** (paso o alias del encargo), nunca escrito a mano; añade el submódulo completo; confirma **solo** en el submódulo; **nunca** hace push. Los pasos del monorepo esperan a `close` y `pointer` |

---

### Decisiones cerradas de la v0.10.0 / Closed decisions for v0.10.0

**ES:** Las decisiones de la L6 se resolvieron el 2026-09-22, antes de escribir código.

**EN:** The L6 decisions were resolved on 2026-09-22, before writing any code.

| Tema | Decisión |
|------|----------|
| Casa de la evidencia | `docs/evidence/{fase}/{modulo}/{lenguaje}.md`, en el monorepo y junto al checklist y al roadmap que `close` toca. Antes de esto `VALIDATION.md` citaba un `$EVIDENCE_DIR` que ningún documento definía |
| Código de `validate` | `4` con hallazgos y `1` sin validador: el contrato mantiene separado «no pude ejecutarlo» de «lo ejecuté y está mal». `VALIDATION.md` preveía `1` para las dos cosas y se corrige |
| `close` y el roadmap | Edita el contador y la lista entre paréntesis (nombre de presentación y orden derivados de las líneas ya cerradas a `50/50`); `-n` enseña el diff exacto. **No confirma**: el commit es del autor, o de `save` cuando el ámbito `monorepo` se habilite |
| Contador de fase | «Lenguajes con **todos** los módulos de la fase cerrados», sobre los 50 de `.gitmodules`: Fase 0 `50/50`, Fase 1 hoy `0/50`. Se dice en la propia cabecera de la fase |
| Lenguaje por directorio | El objetivo se resuelve **argumentos → estado → directorio**. El estado manda sobre el directorio a propósito; el directorio es el último recurso, para que `cd php && glot test …` no exija `use` |
| `hello` | Se retira en la **v0.10.0**, antes de lo previsto (el contrato decía v1.0.0), y el aviso de verbo desconocido deja de ofrecer el saludo |
| Perfiles de modelo | Versión propia: **L6.5 → 0.11.0**, con L7 desplazada a la 0.12.0. Se configurarán **solo los modelos que ofrece Copilot**, con esfuerzo y tope de créditos ajustados por encargo. El proveedor propio (BYOK) **queda fuera**: exige variables de entorno y `glot` no gestiona claves ni proveedores; el mecanismo queda documentado en [`VALIDATION.md`](VALIDATION.md) por si algún día se quiere enchufar |
| Veredicto de `validate` | Se **lee**, no se interpreta: la plantilla `validate` exige una última línea `glot:validate verdict=clean\|findings findings=N` y `glot` solo acepta esos dos valores. Sin línea, o con otro, devuelve `3` en vez de suponer un resultado |
| Evidencia de la validación | El registro lo escribe `glot` (`docs/evidence/{fase}/{módulo}/{lenguaje}.validate.md`) y **no** se usa `--share`: así funciona también con un validador propio, que no tiene por qué saber escribir sesiones |

---

### Decisiones cerradas de la v0.11.0 / Closed decisions for v0.11.0

**ES:** Las decisiones de la L6.5 se resolvieron el 2026-09-22, antes de escribir código.

**EN:** The L6.5 decisions were resolved on 2026-09-22, before writing any code.

| Tema | Decisión |
|------|----------|
| Qué lleva `model:` | El **id real** del modelo que ofrece Copilot (`gpt-5.6-terra`, `claude-sonnet-5`…) o, desde la **v1.7.3**, uno de **OpenRouter** (`qwen/qwen3.7-plus`, que el delegado de Copilot sirve por su proveedor propio), **no** un alias de perfil: `model:` es clave nativa de los `.prompt.md` de VS Code, así que la plantilla sigue valiendo en el chat del IDE y se lee sin traductor. El alias se descartó por eso |
| El modelo es la clave | La plantilla declara **solo** `model:`; [`data/models.tsv`](../data/models.tsv) fija el esfuerzo, el tope de créditos y el tier de auto. No hay `profile:` en el frontmatter: repetir el mismo dato en dos sitios es una deriva esperando, y el catálogo se audita solo |
| Perfiles | Tres, con nombre de política: `economy` (`qwen/qwen3.7-plus` desde la **v1.7.3**, por OpenRouter, esfuerzo `low`, 30 créditos), `balanced` (`gpt-5.6-terra`, `low`, 90) y `deep` (`claude-sonnet-5`, `high`, 120). El tope del económico es el **mínimo que acepta el CLI** (30): no se puede bajar |
| Reparto por encargo | `balanced` para el **contrato** y la **suite** —los dos siguen estructuras ya homologadas del lenguaje, con `terra`—, `deep` para la **implementación** (`implement`/`fix`/`refactor`, con `sonnet`) y `economy` para el **andamiaje**, la **corrección** y la **documentación** (`scaffold`, `correct`, `validate`, `docs-module`, `docs-language`), que va por **OpenRouter** con esfuerzo `low` (v1.7.3) |
| Cómo llega al delegado | `glot` exporta `COPILOT_MODEL` y `COPILOT_AUTO_TIER` —variables que el CLI sí reconoce— antes del `eval` del delegado, y pasa `--model`, `--reasoning-effort` y `--max-ai-credits` **explícitos** solo en la invocación por defecto de `validate`; desde la **v1.7.3** la línea de Copilot que `glot` publica cita `{effort}`, así que el esfuerzo del perfil también viaja por esa orden. A un `GLOT_DELEGATE` propio se le da entorno, no flags: inyectárselos rompería `GLOT_DELEGATE='wc -l'` |
| Precedencia | Manda la **plantilla**, que es el dato versionado del encargo. El override por corrida no se añade en esta versión: si hiciera falta, será una variable propia (`GLOT_MODEL`) y una fila de decisión, no un flag escondido |
| Modelo fuera del catálogo | Un `model:` que no está en `data/models.tsv` es un **dato que falta**: código `1`, como un marcador sin resolver. Un perfil pedido por argumento que no existe sería **uso**: código `2` |
| Anti-envejecimiento | La lista de modelos la manda el CLI instalado (`copilot help config`). `doctor` informa de la cobertura del catálogo y de si cada modelo de los perfiles sigue en la lista del CLI, para que una fila vieja se vea antes de usarla |
| Sin BYOK | Confirmado: solo modelos de Copilot. El proveedor propio exige variables de entorno y `glot` no gestiona claves ni proveedores; el mecanismo queda documentado en [`VALIDATION.md`](VALIDATION.md) por si algún día se quiere enchufar. **Superado en la v1.7.3**: el perfil de andamiaje, corrección y documentación va por OpenRouter y `glot` apunta su endpoint; la clave sigue siendo del autor |

---

### Decisiones cerradas de la v1.0.0 / Closed decisions for v1.0.0

**ES:** Las decisiones de la L8 se resolvieron el 2026-09-23, antes de escribir código.

**EN:** The L8 decisions were resolved on 2026-09-23, before writing any code.

| Tema | Decisión |
|------|----------|
| Qué deja `install` | **Copia estable**, no un puntero al clon: `glot.sh` + `data/` + `prompts/` a `~/.local/share/glot/`, enlace `~/.local/bin/glot` y los guiones de completado donde cada shell los busca. El bloque del `.bashrc` carga la **copia**, así que mover o borrar el clon no rompe la instalación; `doctor` detecta si la copia quedó vieja respecto al clon |
| Bloque del rc | Delimitado y quirúrgico: `# >>> glot (install) >>>` … `# <<< glot (install) <<<`. `install` y `uninstall` son idempotentes, admiten `-n` y **solo** tocan lo que está entre las dos marcas |
| Capa cargable en bash, no en zsh | La regla 15 del contrato usa `BASH_SOURCE`, que zsh no tiene: la función `glot` (la que hace el `cd` real en `use`) es de bash. zsh conserva el **completado** y sigue usando `cd "$(glot use …)"`. Se dice en la documentación en vez de fingir paridad |
| `use` con `-n` no hace `cd` | La función solo cambia de directorio cuando el verbo es `use` y no hay `-n`: en ensayo la salida es un plan, no una ruta |
| Estado **por raíz** | `<state_dir>/state.<hash8>-<basename>` calculado desde la raíz real del monorepo; `GLOT_STATE_FILE` sigue siendo el override absoluto y `glot path` imprime el fichero **resuelto**. El `state` global viejo no se migra: se avisa una vez y se deja quieto, para que dos monorepos no compartan sprint |
| `doctor` completo | Añade `install:` (bloque presente, ruta que apunta y si existe → instalación rota o vieja), `shell:` (bash/zsh disponibles y si la capa cargable está activa en esta shell), `state_root:` (raíz y fichero resuelto) y `toolchains:` |
| Toolchains: comprobar aquí, instalar en L9 | El **dato** vive en [`data/toolchains.tsv`](../data/toolchains.tsv) (`lang`, `comando`, `serie verificada`), que crece **solo con versiones verificadas** en este entorno (45 de los 50 lenguajes hoy); `doctor` informa de la cobertura y de la presencia y comprueba la **serie del lenguaje del sprint**, porque arrancar las 45 cuesta 5 s medidos y `doctor` se ejecuta a menudo. Un `differs` se informa y no cambia el código; un `missing` sí. L9 queda para **instalar** versiones (el roadmap se ajusta por esto) |
| Encargos sin el nombre del monorepo | Las plantillas dejan de decir `yorche3/programming_languages` en prosa, declaran sus fuentes en el frontmatter (`sources:`) y `glot prompt` **avisa** por stderr si alguna falta; la cabecera del encargo gana la fila `root` |
| Verificación de la 1.0.0 | En el laboratorio, con `HOME` desechable: `install`/`uninstall` sobre un `~` de prueba, `source` en bash real, y el ciclo del sprint en `ruby2`/`php2`/`python2`/`ada2`. Nada se toca en `programming_languages` ni en los 50 submódulos hasta verificarlo |

---

### Decisiones cerradas de la v0.12.0 / Closed decisions for v0.12.0

**ES:** Las decisiones de la L7 se resolvieron el 2026-09-23, antes de escribir código.

**EN:** The L7 decisions were resolved on 2026-09-23, before writing any code.

| Tema | Decisión |
|------|----------|
| `pointer` y el commit | `pointer` **prepara** (verifica la integración, lleva el submódulo al commit integrado, crea y publica la rama `chore/{fase}/{módulo}-pointer` y hace `git add`) y **no confirma**: confirma `save 9`, que es el mismo verbo que confirma el resto del sprint |
| `save` en el monorepo | Se habilita para los pasos de ámbito `monorepo`: `9` añade **solo el submódulo** y `10` añade las rutas del cierre (roadmap, checklist y la evidencia de ese módulo). Sigue **sin hacer push**: eso es del autor |
| Qué apunta `pointer` | Solo a un commit **integrado** en el `main` del submódulo: `fetch` explícito de `origin/main` y `merge-base --is-ancestor`, porque el ref local puede estar viejo y dar un falso OK. La regla de [`CONTRIBUTING.md`](../../docs/CONTRIBUTING.md) —nunca apuntar a una rama de trabajo— pasa de prosa a comprobación. El gitlink se lee con `git ls-tree HEAD -- <lenguaje>` o `git rev-parse HEAD:<lenguaje>`: `git rev-parse <ruta>` devuelve la **ruta**, no el SHA |
| Contrato de `status` | Una línea por lenguaje registrado y **solo lectura**: `lang<TAB>branch<TAB>pointer<TAB>worktree`, con `pointer` ∈ `ok` (el gitlink coincide con el HEAD del submódulo), `differs`, `uninitialised` o `unknown`, y `worktree` ∈ `clean` o `dirty`. Filtrable por lenguaje y **sin resumen**: para contadores ya está `progress` |
| Alcance de `clean` | `git clean -Xfd` —solo lo que el propio `.gitignore` del lenguaje declara como artefacto— en el **directorio del módulo**, más `git submodule sync` del lenguaje. Nunca el monorepo y nunca `docs/`. Borra también lo que el lenguaje ignore aunque parezca útil (`php` ignora `composer.lock`): el dato lo pone su `.gitignore`, no `glot` |
| `clean` y la regla 5 | `clean` no cubre ningún paso del sprint, así que se declara **apoyo a los pasos 5–6** (artefactos viejos fuera antes de verificar) y se dice en la fila de la versión, en vez de relajar la regla |

### Decisiones cerradas de la v1.1.0 / Closed decisions for v1.1.0

**ES:** La versión se cerró el **2026-09-26** pagando el **bloque A**. Lo que sigue son sus decisiones, no deuda: el detalle por tema está en la tabla de esta sección y el cierre, en [`VERSIONS.md`](VERSIONS.md).

**EN:** The version closed on **2026-09-26** by paying **block A**. What follows are its decisions, not debt: the per-topic detail is in this section's table and the closure in [`VERSIONS.md`](VERSIONS.md).

| Tema | Decisión |
|------|----------|
| La secuencia, como dato | [`data/init_sequences.tsv`](../data/init_sequences.tsv), **8 columnas** (lenguaje, orden, directorio de trabajo, modo, comando, requisito, respuestas de `expect`, completado); 18 lenguajes y 28 pasos. `new` imprime el plan con `-n` y lo ejecuta en orden, con `expect` donde se midió que hacía falta. La columna 7 de `languages.tsv` queda como **comando único** |
| Política de inicialización | **R1–R6**: se usa la herramienta **instalada** aunque su salida difiera y se completa a mano (R1); se descarta la que genera una **aplicación** (R2); se aceptan carpetas o documentos extra (R3); el build puede cambiar al más usado (R4); decide la **comunidad** (R5); y el módulo homologado se **actualiza** al retomar su lenguaje (R6). Resultado: **33 `tool` · 17 `manual` · 0 `deferred`** |
| El contrato, con paso propio | El contrato es el paso **`4b`** ([`contract_stub.prompt.md`](../prompts/contract_stub.prompt.md), entonces `contract.prompt.md`) y la suite se desplaza a **`4c`**. Al insertar un paso **en medio**, los siguientes **se recorren**: el cambio se aplicó a la vez en `data/commits.tsv`, `data/models.tsv`, `SPRINT.md`, `WORKFLOW.md`, `CONTRACT.md` y el `step:` de las plantillas |
| Instalación que no envejece a ciegas | `install.meta` guarda **tres huellas** (`sha` de la copia, `script_sha` y `data_sha`) y `doctor` informa `install_data: ok\|stale`; una copia con el `data/` retocado deja de pasar por buena |
| Encargos descubribles | El verbo desconocido **sugiere** el encargo homónimo (`glot suite` → `2` con `glot prompt suite`) y el autocompletado los lista en vivo desde el registro |
| Un solo README de plantilla | `docs-module` remite a «todas las secciones obligatorias de `docs/README_Template.md`» y el harness comprueba que no vuelva a enumerarlas |
| Aislamiento del harness | Limpia `GLOT_STATE_DIR` y `GLOT_DATA_DIR`, además de `GLOT_ROOT` y `GLOT_TOOLCHAINS_FILE` |
| Guía medida, no supuesta | La sección «Secuencias de varios pasos» se corrigió con la medición del 2026-09-26 y el harness la cruza con el dato **en los dos sentidos**; la comprobación encontró deriva el mismo día (tres generadores decía la guía, cuatro declara el dato) |
| Corrección del primer sprint real | Al ejecutar el sprint de `ada` + `data_structures_basics` aparecieron dos huecos del propio bloque A: la secuencia de Ada **no tenía** los dos `alr with` (el pin de la biblioteca y AUnit eran una **nota**, no un comando) y la fila de la guía tampoco; ambos quedaron como comandos con sus 8 columnas. Lo que eso destapa pasa al bloque B |

### Decisiones cerradas de la v1.2.0 / Closed decisions for v1.2.0

**ES:** La versión se **cerró el 2026-09-27** con los **dos delegados** como entrega: el resto del bloque B pasa a la v1.3.0, con las correcciones del paso 4 como prioridad. Como en las versiones anteriores, el tema con decisión abierta —la delegación— se cerró **antes** de escribir el código.

**EN:** The version **closed on 2026-09-27** with the **two delegates** as its delivery: the rest of block B moves to v1.3.0, with the step-4 fixes first. As in previous versions, the open topic —delegation— was closed **before** the code was written.

| Tema | Decisión |
|------|----------|
| Dos delegados con nombre | `GLOT_DELEGATE_COP` (GitHub Copilot CLI) y `GLOT_DELEGATE_AGY` (Antigravity CLI). `GLOT_DELEGATE` sigue valiendo como **alias de COP** —es lo ya documentado— y `doctor` dice cuál resolvió |
| Elección por argumento | `glot ask --delegate copilot\|antigravity <encargo> [lenguaje] [fase/módulo]`. Sin el argumento: con **una** variable definida se usa esa; con **las dos**, error `2` que pide elegir — como con `{suite}` ambiguo, no se adivina |
| Marcadores en la orden | La orden del delegado usa el **mismo vocabulario de marcadores** que el resto del tooling: `{root}` (raíz del monorepo) y `{module_dir}` (directorio del módulo) se expanden **antes** de ejecutarla, y un marcador sin resolver es error `1` que lo nombra |
| Entorno del delegado | `ask` exporta `GLOT_ROOT` y `GLOT_MODULE_DIR` —además de `COPILOT_MODEL` y `COPILOT_AUTO_TIER`—, así que la orden puede citar las rutas **por variable** en vez de escribirlas |
| `install` imprime, no escribe | La orden del delegado es **del autor** —lleva su ruta, su modelo y a veces un permiso—, así que `install` **no** la pone en el rc: al terminar imprime las dos líneas de `export` listas para pegar, con los **marcadores sin resolver**. `doctor` informa `delegate_cop:` y `delegate_agy:` |
| Nada del autor en el repositorio | En `scripts/` —código, datos y documentación— no hay rutas del `HOME`, nombres de usuario, tokens ni claves: los ejemplos usan `{root}`, `$GLOT_ROOT` o `<ruta-del-clon>`. Lo que el autor pega en su rc vive en **su** entorno |

**ES:** Estado medido el 2026-09-27 en este entorno: los dos binarios están presentes (`copilot` = GitHub Copilot CLI 1.0.88 y `agy` 1.2.12) y las órdenes son las del autor, documentadas **con marcadores** para no versionar su ruta. La que justifica las banderas está medida en la deuda de arriba: `-p "$(cat)"` porque el encargo llega por **stdin**, `--add-dir` porque el sandbox deja fuera la especificación y el `gitdir` del submódulo, y `agy` porque sus permisos son **por proyecto** y hay tres clases (`command(...)`, `read_file(...)`, `write_file(...)`) con `*` admitido. **Remedido el 2026-09-30** (v1.6.1): `copilot` 1.0.89 y `agy` 1.2.14, y la opción del modelo de AGY es **`--model`** —`-m` **no** existe: `flags provided but not defined: -m`—, con el marcador `{model}` que resuelve el perfil.

**EN:** State measured on 2026-09-27 in this environment: both binaries are present (`copilot` = GitHub Copilot CLI 1.0.88 and `agy` 1.2.12) and the commands are the author's, documented **with placeholders** so that their path is not versioned. Re-measured on 2026-09-30 (v1.6.1): `copilot` 1.0.89 and `agy` 1.2.14, and AGY's model option is **`--model`** —`-m` does **not** exist— with the `{model}` placeholder resolved from the profile.

```bash
export GLOT_DELEGATE_COP='copilot -C {module_dir} -p "$(cat)" --add-dir {root} --allow-all-tools --reasoning-effort {effort}'
export GLOT_DELEGATE_AGY='agy --model {model} -p "$(cat)" --add-dir {root}'
glot ask --delegate copilot implement ada algorithms/data_structures_basics   # el encargo va a COP
glot ask --delegate antigravity contract_stub ballerina algorithms/data_structures_basics   # y a AGY
```

---

### Decisiones cerradas de la v1.3.0 / Closed decisions for v1.3.0

**ES:** La versión se **cerró el 2026-09-27**, antes de tiempo: entró todo lo medible del bloque B —el paso 4 completo, el **paso de corrección** `4d` y el **modelo de ramas de `pointer`**, más el bug de `close` que apareció al usarlo—, y lo que no se pudo medir aquí pasó al plan de la v1.4.0. Como siempre, cada tema con decisión abierta se cerró **antes** de escribir su código.

**EN:** The version **closed on 2026-09-27**, earlier than planned: everything measurable in block B went in —step 4 complete, the **correction step** `4d` and **`pointer`'s branch model**, plus the `close` bug that showed up while using it— and what could not be measured here moved to the v1.4.0 plan. As always, every topic with an open decision was closed **before** its code was written.

| Tema | Decisión |
|------|----------|
| El **runner de pruebas** | Es del paso **`4a`**: el esqueleto lo deja **arrancando sin casos** y la **suite no lo crea** —si falta o no arranca, se detiene—. Estaba en los dos sitios a la vez (el `4a` lo daba por hecho y el `4c` lo añadía «si el framework no trae»), y así se quedó sin escribir en `assembly`: `make build` se paró en el enlace hasta escribirlo a mano. Se aplica en [`scaffold.prompt.md`](../prompts/scaffold.prompt.md), [`suite.prompt.md`](../prompts/suite.prompt.md) y el paso 4 de [`SPRINT.md`](SPRINT.md), y el harness comprueba **las dos mitades** |
| Orden de trabajo | Primero las correcciones del paso 4 —el runner y el **completado** de la secuencia ([`data/init_sequences.tsv`](../data/init_sequences.tsv), que se imprime pero no se ejecuta ni se comprueba, y por eso el `tests/alire.toml` de Ada quedó sin `aunit` hasta hacerlo a mano)—; después el resto del bloque B. **Cumplido**: el paso 4, el `4d` y `pointer` entraron; el resto es el plan de la v1.4.0 |

### Plan de la v1.4.0 / v1.4.0 plan

**ES:** Lo que queda del bloque B, en este orden y sin abrir capa nueva:

1. ✅ **El alcance real de `verify`** — **hecho el 2026-09-27**: `verify` es *lint* idiomático (sintaxis y formato) y nada más; la **suite entera** es de `test`, los **valores codificados para aprobar** (*hardcode*) son de `validate` y el **análisis estático de seguridad es un no-objetivo** escrito. Aplicado en la ayuda del verbo, [`CONTRACT.md`](CONTRACT.md), el paso 6 de [`SPRINT.md`](SPRINT.md), [`validate.prompt.md`](../prompts/validate.prompt.md), la columna 5 de [`data/README.md`](../data/README.md) y 11 casos del harness.
2. ✅ **La deriva repo → copia** — **hecho el 2026-09-27**: `doctor` mide **las dos orillas** por separado (`install_copy:` la copia frente a lo instalado; `install_source_state:` la fuente frente a lo instalado, con `moved` para un clon que ya no está y sin marcar por ello la copia como vieja), el resumen `install_stale:` sigue, el remedio (`glot install`) va por stderr y el harness monta una **fuente desechable** para medir cada orilla por separado (14 casos). Al medirlo se supo que la comparación con la fuente **ya existía desde la v1.1.0**: lo que faltaba era **distinguir las orillas**.
3. ✅ **La política de CI** por submódulo — **hecha el 2026-09-27**: escrita **antes** de añadir workflows, en [`docs/WORKFLOW.md`](../../docs/WORKFLOW.md): la CI del ciclo vive en el monorepo (que es el único sitio con `glot`, catálogo, especificaciones y acta), llama a los verbos del catálogo (`glot test`, `glot verify`) en vez de copiar el comando, **comprueba y no firma** —el acta de `docs/evidence/` la firma el autor y la CI no escribe en ella—, su disparador es el puntero del submódulo, y la CI del tooling (el SAST de `scripts/**`) es **CI del repositorio**, no el verbo `verify`.
4. ✅ **El `cd` en tubería** — **hecho el 2026-09-27**: la ayuda de `use` avisa de que el `cd` de la capa solo llega si el verbo corre en tu shell —en una tubería corre en un subshell y se queda ahí, limitación de bash y no del verbo—, con la versión en inglés, el mismo aviso en el mensaje final del verbo, la nota en [`CONTRACT.md`](CONTRACT.md) y 9 casos del harness (ayuda de `use` y de `doctor`).
5. ✅ **Las filas de `toolchains.tsv`** — **hecho el 2026-09-27**: la suposición de que no se podían medir aquí era falsa para cuatro de las cinco (estaban `alr`, `ros`, `rexx` y `scalac`), así que entran `ada` (`alr --version` → `2.1`), `common-lisp` (`ros run -- --version` → `2.6`), `rexx` (`rexx -v` → `5.2`) y `scala` (`scalac -version` → `3.9`). `rescript` sigue sin fila porque su toolchain no está instalada, y queda como **excepción declarada**.
6. ✅ **La tabla de módulos del roadmap** — **hecho el 2026-09-27**: se declara **vista manual** y se le quita el contador (la columna de lenguajes desaparece de las tablas de [`docs/ROADMAP.md`](../../docs/ROADMAP.md)), con una nota que remite al **bloque de contadores**, que es el que lee `glot progress`: una sola verdad para cada número.
7. ✅ **La `suite` sin falso positivo** — **hecho el 2026-09-27**: el encargo distingue el contrato **inválido** (detiene el paso) de «aún no enlaza» (no lo detiene), admite la **compilación sin enlace** con el comando del lenguaje (`gprbuild -c -cargs -gnatc` en Ada) mientras falte el cuerpo, y traslada la ejecución y su contra-verificación al **acta del paso 6**; [`SPRINT.md`](SPRINT.md) y el harness lo recogen.

**EN:** What is left of block B, in this order and without opening a new layer: 1. the **real scope of `verify`** (idiomatic lint **plus** the whole suite passing **plus** no hardcoded values, with static security analysis as an explicit non-goal); 2. the **repo → copy drift** in `doctor` (compare both shores); 3. the **CI policy** per submodule, written before adding workflows; 4. the **`cd` in a pipe** note in `use`'s help; 5. the **five `toolchains.tsv` rows**, which need a verified version command that cannot be measured here today; 6. the **module table**, deciding whether `close` keeps both views or the table becomes a manual view without a counter; 7. the **`suite` without a false positive** when the language needs the implementation to link (separate “invalid contract” from “missing body” and allow the check **without linking**).

### Cierre de la v1.5.0 / v1.5.0 closure

**ES:** **Seis entradas**, **pagadas el 2026-09-28** (bloques C y D): las **dos** que midió el sprint de `c` + `data_structures_basics` el 2026-09-27 y las **cuatro** que midió el **recorrido completo del ciclo** en el laboratorio el 2026-09-28:

1. ✅ **El contrato se encarga como `contract_stub`** — **hecho el 2026-09-28**: el paso `4b` deja el contrato **y los esqueletos** de todas sus operaciones —una definición por cada declaración, con el cuerpo vacío y el retorno del indicador natural, con la forma que cada familia de lenguaje exige—, para que el `4c` **compile y enlace** aunque la implementación sea del paso 5. El encargo se renombró (`contract` → `contract_stub`) en la plantilla y en su `name:` ([`contract_stub.prompt.md`](../prompts/contract_stub.prompt.md)), en `data/models.tsv`, en el **alias** del catálogo de commits ([`data/commits.tsv`](../data/commits.tsv)), en la tabla de [`SPRINT.md`](SPRINT.md) y en las referencias de [`CONTRACT.md`](CONTRACT.md), [`VALIDATION.md`](VALIDATION.md), [`README.md`](../README.md) y los encargos `scaffold`, `suite` y `fix`. La `suite` pasa a **consumir** los esqueletos: si el contrato llegara sin ellos, el enlace roto es un **defecto del `4b`**, no de la suite. El harness cubre las cuatro cosas (el registro, el alias del catálogo, el ordinal `4b` y el contenido del encargo).
2. ✅ **El paso de corrección, alineado con el resto del CLI** — **hecho el 2026-09-28**: la opción pasa a **`--cause`** —en inglés, como `-n/--dry-run`, `-q/--quiet` y `--delegate`— y **`--causa` se acepta como alias** mientras se documenta el cambio. Al día la ayuda larga y la del listado (`glot help save`), el mensaje de error, el encargo [`fix.prompt.md`](../prompts/fix.prompt.md), [`SPRINT.md`](SPRINT.md) y [`CONTRACT.md`](CONTRACT.md). El harness comprueba la forma larga, la pegada (`--cause=`), el alias y el texto ausente.
3. ✅ **El ciclo dice lo que le toca al autor** — **hecho el 2026-09-28**: al confirmar el paso **7** o el **8** con la rama del sprint sin integrar, `save` imprime el bloque de integración (`switch main`, `merge --no-ff`, `push origin main`) y el verbo siguiente; `pointer` **frena** si esa rama tiene commits que el `main` del submódulo no tiene —y lo comprueba **antes** de su atajo de idempotencia, porque volver a `main` sin fusionar dejaba los seis commits del módulo fuera del puntero, en silencio—; y `close` exige que el gitlink apunte al `HEAD` del submódulo, nombrando los dos commits y el remedio.
4. ✅ **El orden del ciclo, corregido** — **hecho el 2026-09-28**: el paso **8** (`docs-language`) pasa a la fase A, **antes** de la integración, porque sus índices viven **dentro** del submódulo y confirmarlo después dejaba el gitlink atrás; [`SPRINT.md`](SPRINT.md) gana la sección de la **integración** (solo el autor), la del **paso a paso de cada verbo** y la de lo que **solo puede hacer el autor**.
5. ✅ **La normalización del índice de fuentes** — **hecho el 2026-09-28**: un lenguaje cuyo *autoloader* indexa `src/` tiene que **regenerarlo** después de crear los ficheros (medido: el `composer require` de `new` deja el mapa del `src/` vacío y la suite falla con «Class not found» hasta un `composer dump-autoload`); queda dicho en [`scaffold.prompt.md`](../prompts/scaffold.prompt.md).

**ES:** De paso se reparó la ayuda del listado de `pointer`, que aún anunciaba la creación y publicación de la rama `chore/{fase}/{módulo}-pointer` que la **v1.3.0** retiró: el verbo prepara el gitlink **en la rama activa**. Lo comprueba el harness.

**EN:** The **six entries** the sprint of 2026-09-27 and the lab walkthrough of 2026-09-28 measured, **paid on 2026-09-28** (blocks C and D): 1. the contract is requested as **`contract_stub`** —step `4b` leaves the contract **and the skeletons** of all its operations— so that `4c` compiles **and links** even though the body belongs to step 5, with the request renamed everywhere and the `suite` now **consuming** the skeletons; 2. the **correction step** aligns its option with the rest of the CLI (`--cause`, with `--causa` accepted as an alias); 3. the **cycle now tells the author what is theirs** —the integration block after step 7 or 8, `pointer` stopping on unmerged work and `close` requiring the gitlink to match the submodule `HEAD`—; 4. the **cycle order is fixed**: step 8 belongs to the submodule and runs before the integration, with the new `SPRINT.md` sections; 5. the **source index normalisation** in the `scaffold` request. While doing so, the listing help for `pointer` was repaired: it still announced the `chore/…-pointer` branch that **v1.3.0** removed.

---

## ✅ Decisiones cerradas / Closed decisions

**ES:** Las tres decisiones que quedaban abiertas para la v0.6.0 se resolvieron el 2026-09-22.

**EN:** The three decisions pending for v0.6.0 were resolved on 2026-09-22.

| Tema | Decisión |
|------|----------|
| Contador de `progress` | El denominador son los **50** submódulos de `.gitmodules`. `progress` informa de los dos números: `registrados 50` (pertenencia a `.gitmodules`) y `homologados X` (módulos terminados). Cualquier contador `X/49` que quedara en la documentación se corrige a `X/50` |
| Vocabulario | Se mantiene **homologado** para el estado «finalizado\|concluido» y para marcar que el estado actual se actualizó; **registrado** queda reservado a la pertenencia técnica a `.gitmodules` |
| División de prompts | `module-readme.prompt.md` cubría README del módulo **más** índices y roadmap: **hecho** en la v0.8.0, con `docs-module` (paso 7) y `docs-language` (paso 8) separados y versionados en `scripts/prompts/` |

### Prompts: alcance actual / Prompts: current scope

**ES:** Las plantillas **normalizadas viven versionadas** en [`glot/prompts/`](../prompts/), junto al tooling: `glot prompt` las lista y las arma con el estado del sprint. Son la **única** fuente.

**EN:** The **normalised templates are versioned** in [`glot/prompts/`](../prompts/), next to the tooling: `glot prompt` lists them and builds them from the sprint state. They are the **only** source.
