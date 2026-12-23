---
name: implementation
description: Completar o corregir la implementación del módulo asignado y pasar a su verificación
role_catalog: docs/AGENT_ROLES.md
---

# Encargo — implementación / Implementation assignment

## Un agente, tres enfoques / One agent, three approaches

**ES:** Este agente conserva el contexto del lenguaje y módulo asignados.
Los tres prompts son enfoques del mismo agente, no delegaciones a otros agentes:

1. [Stub idiomático](idiomatic_stub.prompt.md): firmas y esqueletos, sin algoritmos.
2. Este prompt: revisar, corregir y completar implementación.
3. [Cierre de implementación](implementation_closure.prompt.md): verificar,
   pedir permiso si hay defectos y avisar que se puede avanzar cuando toda la
   checklist técnica esté conforme. No ejecuta `evidence`, `validate` ni
   documentación posterior.

**EN:** This agent retains the assigned language and module context.
The three prompts are approaches for the same agent, not delegations:
idiomatic signatures and skeletons; implementation review and completion;
then verification, permission-gated corrections, and a readiness notice once
the technical checklist passes. No `evidence`, `validate`, or subsequent
documentation is performed.

## Apertura compartida / Shared opening

**ES:** Los llamados con que el autor abre estos enfoques están en
[`README.md`](README.md): `genera` abre el stub, `revisa` analiza sin corregir,
`corrige` es el único que autoriza cambios, `realiza implementación` recorre la
implementación y `cierra` termina en el aviso de avance.

**EN:** The callers the author uses to open these approaches live in
[`README.md`](README.md): `genera` opens the stub, `revisa` analyses without
fixing, `corrige` is the only one authorising changes, `realiza implementación`
walks the implementation and `cierra` ends with the readiness notice.

**ES:** Esta sección rige los tres enfoques. «Pasamos a `{language}`» asigna
el lenguaje al módulo y fase actuales; también comunica que el autor da por
cerrado el lenguaje anterior. No sigue trabajando en él ni ejecuta su cierre,
merge, commit o push. Esa señal no prueba integración Git ni autoriza cambiar
el roadmap.

**EN:** This section governs all three approaches. “Pasamos a `{language}`”
assigns that language to the current module and phase, and communicates that
the author considers the previous language closed. Do not continue its work
or execute its closure, merge, commit, or push. The signal does not prove Git
integration or authorize roadmap changes.

**ES:** Al recibir la señal:

1. Identifica `{language}`, `{phase}`, `{module}`, especificación, ruta y rama
   a partir del encargo y contexto vigente; no arrastres el lenguaje anterior.
2. Si el autor señala un fallo o paso de inicio, usa ese enfoque. Si no lo
   indica, pregunta con cuál iniciar; la apertura no autoriza los tres pasos
   automáticamente. Pregunta también si falta fase o módulo o son ambiguos.
3. Lee `AGENTS.md` y reglas locales; ejecuta `git status --short` y
   `git submodule status` en la raíz y comprueba rama y cambios del submódulo.
   Conserva trabajo existente. La petición permite trabajar en la rama activa
   del sprint indicado, no cambiarla ni editar un sprint ajeno.
4. Confirma el contexto con las fuentes reales. Si glot está disponible,
   `glot status {language}` y `glot modules {phase}` son consultas de solo
   lectura para contrastar rama, puntero y catálogo. No ejecuta `glot use`,
   `prompt`, `ask` ni cambios de asignación. Si contexto y repositorio difieren,
   pregunta antes de escribir. Sin glot, usa Git, roadmap y especificación;
   no inventes una sesión ni instales tooling solo para esta consulta.
5. Confirma brevemente lenguaje, fase, módulo, rama y enfoque antes de actuar.
   Una nueva apertura reemplaza el contexto anterior, no sus archivos.

**EN:** On that signal:

1. Resolve language, phase, module, specification, path, and branch from the
   current assignment; do not carry over the previous language.
2. Use the author's stated failing step or starting approach. Otherwise ask
   which approach to start; opening does not automatically authorize all three.
   Ask when phase or module is missing or ambiguous.
3. Read acting rules; check root Git status and submodules plus the selected
   submodule's branch and changes. Preserve existing work. The assignment
   permits work on the specified sprint's active branch, not switching branches
   or editing another sprint.
4. Verify context against real sources. If available, use read-only
   `glot status {language}` and `glot modules {phase}`. Never run `use`, `prompt`,
   `ask`, or assignment mutations. Ask on mismatches. Without glot, use Git,
   roadmap, and specification; do not invent a session or install tooling solely
   for this check.
5. Briefly confirm language, phase, module, branch, and approach before acting.
   A new opening replaces context, not files.

## Fuentes y límites compartidos / Shared sources and boundaries

**ES:** Lee [roles](../docs/AGENT_ROLES.md),
[guía de agentes](../docs/AGENT_Template.md),
[workflow](../docs/WORKFLOW.md), la especificación vigente y su guía de
implementación si existe. Contrasta capacidades y adaptaciones con
[familias](../docs/ruleset/PARADIGM_FAMILIES.md),
[características](../docs/ruleset/data/language_characteristics.tsv),
[nombres](../docs/ruleset/data/canonical_names.tsv) y
[política](../docs/ruleset/DEVIATION_POLICY.md).
Las fichas de idioms son opcionales; no convierten decisiones históricas en
pruebas de capacidades actuales.

**EN:** Read roles, agent guide, workflow, current specification and any
implementation guide. Check families, characteristics, names, and deviation
policy. Idioms records are optional; historical decisions do not prove current
capabilities.

**ES:** Las bases de forma del mismo lenguaje son `data_structures_basics`,
después `numbers`: inspecciona código, tests, runner, manifiesto y README
pertinentes. Declara una base ausente, no homologada o autorreferente. La
especificación gobierna contrato, dominio, variantes, orden, errores y costes;
la fase limita las construcciones. No añadas bibliotecas que resuelvan el
ejercicio, interfaces, algoritmos o variantes no requeridos.

**EN:** Same-language form references are `data_structures_basics`, then
`numbers`: inspect relevant code, tests, runner, manifest, and README. Declare
missing, unhomologated, or self-referencing bases. Specification governs
contract, domain, variants, order, errors, and costs; phase limits constructs.
Do not add libraries solving the exercise or unrequired interfaces, algorithms,
or variants.

**ES:** No commits, push, integración, cambios de ramas, punteros, roadmap,
checklist de cierre ni ejecución de `glot evidence` sin autorización específica.
No uses cuentas ni credenciales del autor. No atribuyas revisión a otros agentes.
Usa preguntas explícitas para decisiones normativas o conflictos, no supuestos.

**EN:** No commits, push, integration, branch changes, pointers, roadmap,
closure-checklist changes, or `glot evidence` execution without specific
authorization. Do not use author accounts or credentials or claim other agents
reviewed the work. Ask about normative decisions or conflicts rather than assume.

## Procedimiento de implementación / Implementation procedure

**ES:** Rol principal: **Senior Software Developer**. Integra criterio del
Language-Specific SME y Computer Scientist; SDET para cambios de tests
necesarios, sin invocar agentes separados por rol.

1. Revisa el estado real: intento del autor, código parcial, `contract_stub`,
   stub idiomático o archivos vacíos. No regeneres lo que ya sirve.
2. Contrasta firmas, representación, operaciones y tests con la especificación.
   Identifica errores concretos y partes faltantes antes de editar.
3. Esta petición autoriza corregir y completar el código del módulo. Corrige
   la causa y completa lo requerido; conserva nombres y lógica válidos del
   autor. Ajusta build o tests solo si es necesario para este cambio y dentro
   del contrato. No debilites aserciones, omitas casos ni adaptes resultados
   esperados a una implementación incorrecta.
4. Usa compilación, análisis y suite nativos pertinentes. Añade casos enfocados
   si falta cobertura del comportamiento requerido. Si falta la suite del
   módulo completa, solicita el paso de suite: no declares cierre con una
   comprobación parcial. Reporta dependencias o infraestructura bloqueantes
   sin sustituirlas silenciosamente.
5. Cuando lo requerido esté completo y las comprobaciones pasen, continúa con
   [cierre de implementación](implementation_closure.prompt.md) en este mismo
   agente. Aplica su puerta de autorización si detecta nuevos defectos.
   Si hay un bloqueo, no avances: entrega evidencia, causa y siguiente acción.

**EN:** Principal role: **Senior Software Developer**, integrating relevant
language, algorithm, and test judgement without separate agents by role.
Inspect the author's attempt, partial implementation, stubs, or empty files;
preserve useful work. Compare API, representation, operations, and tests against
the specification. This request authorizes implementation fixes and completion;
make only necessary build/test changes without weakening assertions or omitting
cases. Run relevant native build, analysis, and tests. Add focused missing cases;
request the suite step if the complete module suite is absent rather than close
on partial checks. Report dependency or infrastructure blockers explicitly.
When complete and checks pass, continue to the closure prompt in this same agent,
respecting its permission gate for newly discovered defects. Do not advance on
a blocker; report evidence, cause, and next action.
