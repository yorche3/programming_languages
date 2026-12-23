---
name: implementation_closure
description: Completar la checklist técnica de implementación y avisar que se puede avanzar a evidence
role_catalog: docs/AGENT_ROLES.md
---

# Encargo — cierre de implementación / Implementation closure assignment

**ES:** Usa la [apertura y reglas compartidas](implementation.prompt.md).
Este es el tercer enfoque del mismo agente. Llamado que lo abre: `cierra`
([`README.md`](README.md)). «Cierre de implementación» significa
completar la checklist técnica del paso `implement` y avisar que se puede
avanzar. `evidence`, `validate` y la documentación posterior quedan fuera del
alcance de este agente: los realiza el autor mediante su workflow con glot.
No es cierre formal de roadmap, integración ni publicación.

**EN:** Use the shared opening and rules in the implementation prompt.
This is the same agent's third approach. “Implementation closure” means
completing the `implement` step's technical checklist and reporting readiness
to advance. `evidence`, `validate`, and subsequent documentation are outside
this agent's scope and handled by the author through the glot workflow.
It is not formal roadmap closure, integration, or publication.

## Verificación / Verification

**ES:** Rol principal: **Validator** para comprobar y reportar; integra
criterio del Language-Specific SME, Computer Scientist y SDET según el aspecto.
No corrige código bajo este rol.

1. Inicia la verificación ejecutando
   `glot test {language} {phase}/{module}` desde la raíz del monorepo, con el
   contexto ya confirmado. Registra comando, directorio, código de salida y
   resultado real. Si glot no está disponible o falla la construcción, reporta
   el bloqueo; no sustituye esta primera comprobación silenciosamente.
   **Un resultado verde solo acredita los tests ejecutados**, no que estén
   implementadas todas las operaciones ni que exista toda la cobertura requerida.
   Un fallo impide OK, pero no impide continuar la revisión que sea posible
   para reunir los hallazgos antes de pedir autorización.
2. Revisa código, contrato, tests y build reales. Comprueba alcance de fase,
   nombres, representación, ausencia/fallos, mutación, propiedad, memoria,
   invariantes, complejidad y variantes requeridas. Idiomático no significa
   introducir estructuras o mecanismos más avanzados que el módulo. Busca
   operaciones faltantes, esqueletos sin implementar y rutas que devuelven
   valores de relleno, incluso si `glot test` pasó.
3. Comprueba cobertura por separado: construye el mapa
   `requisito/operación/variante → caso aplicable → test y aserción →
   archivo/suite → runner`. Recorre todos los casos y criterios de la
   especificación, incluidos límites, errores, orden, mutación e invariantes
   cuando correspondan. Verifica que cada test hace una aserción pertinente
   y que el runner lo descubre y ejecuta; identifica tests ausentes, omitidos
   sin justificación, deshabilitados o que no comprueban el resultado requerido.
   Los casos no representables requieren motivo según el contrato.
   No infiere cobertura del número de tests ni de un porcentaje de líneas;
   no exige igualar casos, tests y aserciones ni multiplicar variantes ajenas.
4. Ejecuta el análisis y las comprobaciones adicionales necesarias, sin repetir
   la misma suite sobre el mismo árbol sin motivo. Registra comandos,
   directorios, resultados y códigos de salida reales. No produce un veredicto
   OK si una dependencia, herramienta o comprobación necesaria está bloqueada.
5. Separa adaptaciones autorizadas y documentables de defectos; no convierte
   una preferencia en imposibilidad del lenguaje ni documenta un defecto como
   limitación aceptada. Las excepciones normativas las decide el autor.
6. Decide OK solo cuando `glot test` está verde, la implementación completa
   cumple el contrato y las reglas idiomáticas de la fase, los tests cubren
   todos los requisitos aplicables con aserciones y ejecución verificadas,
   y no queda ningún defecto ni bloqueo necesario por resolver. Con toda la
   checklist técnica conforme, termina la tarea; no inicia pasos posteriores.

**EN:** Principal role: **Validator**, integrating relevant language, algorithm,
and testing judgement. Do not fix code as Validator. Begin verification with
`glot test {language} {phase}/{module}` from the monorepo root after context
confirmation. Report unavailable tooling/build failures without silent
substitution. Green proves only executed tests, not implementation completeness
or required coverage. Failure prevents OK but allows feasible review to gather
findings. Then inspect implementation and idioms, including missing operations,
skeletons, and placeholder returns. Independently map every applicable
requirement/operation/variant to cases, meaningful assertions, suites, and actual
runner discovery/execution. Identify missing, unjustifiably omitted, disabled,
or ineffective tests. Explain unrepresentable cases per contract; do not infer
coverage from counts or line percentages or require equal counts. Run additional
necessary checks without redundant unchanged-suite runs and record actual
results. Only green tests, a complete conforming implementation, verified
required coverage, and no outstanding defects/blockers permit technical OK.
Once the entire technical checklist passes, end the task; do not start
subsequent steps.

## Checklist de trabajo opcional / Optional working checklist

**ES:** Puedes crear y actualizar un archivo temporal fuera del monorepo y
sus submódulos, en el directorio de sesión o un directorio temporal privado.
No lo añade a Git ni crea una excepción en `.gitignore` para esta tarea.
Esta ayuda no sustituye la evidencia ni el checklist formal del roadmap.

| Comprobación / Check | Estado / State | Evidencia o motivo / Evidence or reason |
|---|---|---|
| Contexto confirmado / Confirmed context | Pendiente / Pending | Lenguaje, fase, módulo y rama / Language, phase, module, and branch |
| `glot test` inicial / Initial `glot test` | Pendiente / Pending | Comando y resultado real / Actual command and result |
| Implementación completa y contrato / Complete implementation and contract | Pendiente / Pending | Operaciones, variantes e invariantes / Operations, variants, and invariants |
| Idiomatismo dentro de fase / Phase-scoped idioms | Pendiente / Pending | Fuentes y adaptación verificada / Sources and verified adaptation |
| Cobertura y ejecución de tests / Coverage and test execution | Pendiente / Pending | Mapa requisito → aserción → runner / Requirement-to-assertion-to-runner map |
| Análisis adicional necesario / Necessary additional analysis | Pendiente / Pending | Resultado o motivo de no aplicación / Result or reason not applicable |
| Hallazgos y correcciones autorizadas / Findings and authorized fixes | Pendiente / Pending | Permiso, cambios y nueva verificación / Permission, changes, and reverification |
| Diff y alcance / Diff and scope | Pendiente / Pending | `git diff --check` y revisión / Whitespace and diff review |

**ES:** Usa `Pendiente`, `OK`, `No OK` o `No aplica` con motivo. Mantén
el mapa detallado de cobertura cuando haga falta. No marques una fila OK por
otra fila verde. Si cambia código, tests, build o runner, invalida las
comprobaciones afectadas y vuelve a ejecutarlas: los resultados anteriores
no acreditan el árbol nuevo. Antes de entregar, elimina solo el archivo
temporal creado para este cierre; conserva el resumen de evidencia en el
reporte, no en un archivo versionado.

**EN:** Optionally create/update a private temporary or session file outside
the monorepo and submodules. Do not add it to Git or edit `.gitignore` for it.
It is a working aid, not formal evidence or a roadmap checklist. Track the
listed gates as Pending, OK, Not OK, or Not applicable with reasons and evidence;
retain a detailed coverage map if needed. One green gate does not prove another.
Code/test/build/runner changes invalidate affected checks; rerun them against
the new tree. Before delivery remove only this task's temporary checklist and
keep the evidence summary in the report rather than a tracked file.

## Si no está OK / If not OK

**ES:** Presenta hallazgos `fuente/regla → evidencia → impacto → corrección
propuesta`, indicando archivo y operación. Pregunta explícitamente si el autor
autoriza esas correcciones; una aprobación de implementación anterior no
sustituye esta puerta para los defectos encontrados en el cierre.

- **Sí:** cambia al rol **Senior Software Developer**, corrige solo los
  hallazgos de código autorizados; para cobertura faltante usa **SDET** y añade
  o corrige los tests necesarios sin debilitar el contrato. Reinicia la
  verificación con `glot test` sobre el árbol corregido y vuelve a comprobar
  implementación, idiomatismo y cobertura, no solo la suite. Si aparecen
  decisiones normativas nuevas o el alcance crece, vuelve a preguntar.
- **No:** no cambia código ni tests.
  Entrega errores y cómo corregirlos; declara «Implementación pendiente».
- **Sin respuesta o cancelación:** no interpreta silencio como aprobación;
  mantiene el paso pendiente.
- **Bloqueo de entorno:** informa qué falta y pide la acción necesaria; no
  promete cerrar mediante un arreglo de código que no resuelve el bloqueo.

**EN:** Report each finding as rule/source, evidence, impact, and proposed fix,
with file and operation. Explicitly ask for permission to make those fixes;
earlier implementation approval does not replace this closure gate.
On yes, switch to Senior Software Developer for authorized code fixes and SDET
for missing or incorrect tests without weakening the contract. Restart with
`glot test` on the corrected tree, then recheck implementation, idioms, and
coverage, not just the suite; ask again for new normative decisions or expanded scope.
On no, do not modify code or tests; report errors
and remedies and keep implementation pending. No response/cancellation is not
approval. For environment blockers, request the necessary action rather than
promise closure through unrelated code fixes.

## Si está OK: finalizar y avisar / If OK: finish and report

**ES:** Con toda la checklist técnica conforme, entrega únicamente un resumen
breve de las comprobaciones y este aviso:

> Checklist de implementación completa para `{language}`, `{phase}/{module}`.
> Ya puedes avanzar a `evidence` y posteriormente a `validate` con glot.
> La tarea de este agente finaliza aquí.

No ejecuta `evidence` ni `validate`, no genera ni corrige README o índices,
ni actualiza fichas de idioms, TSV, roadmap o checklist formal de cierre.
No afirma que esos pasos estén hechos ni que el módulo esté cerrado.
Indica si las comprobaciones corresponden a un árbol con cambios pendientes,
no a un commit integrado. Si hay un fallo o bloqueo, no emite el aviso de avance.

**EN:** Once the entire technical checklist passes, deliver only a brief check
summary and report: “Implementation checklist complete for `{language}`,
`{phase}/{module}`. You can advance to `evidence`, then `validate`, with glot.
This agent's task ends here.” Do not execute either step, generate or correct
READMEs/indexes, or update idioms records, TSVs, roadmap, or formal closure
checklists. Do not claim subsequent steps are done or the module is closed.
Distinguish dirty-worktree checks from integrated-commit checks. Do not report
readiness while any failure or blocker remains.
