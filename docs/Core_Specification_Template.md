---
layout: default
title: Plantilla de especificación Core / Core specification template
nav_exclude: true
---

# Plantilla de especificación Core / Core specification template

**ES:** Usa esta estructura para las especificaciones de módulos Core. Las
secciones principales son estables y mantienen el mismo orden para lectores,
autores y prompts. El contenido específico del tema se organiza como
subsecciones dentro de esas secciones; no se crean estructuras paralelas por
módulo. No copies ejemplos, decisiones ni requisitos de este esqueleto como si
fueran el contrato de un módulo.

**EN:** Use this structure for Core module specifications. The top-level
sections are stable and retain the same order for readers, authors, and prompts.
Topic-specific material belongs in subsections under those sections; do not
create a separate structure for each module. Do not copy examples, decisions,
or requirements from this skeleton as if they were a module's contract.

## Reglas de uso / Usage rules

- Conserva las secciones principales y su orden. Usa las subsecciones sugeridas
  cuando apliquen y agrega subsecciones temáticas dentro de la sección
  correspondiente; no renombres ni omitas los anclajes principales.
- Mantén equivalencia español/inglés. No es necesario traducir identificadores,
  nombres de algoritmos ni notación, pero sí explicar su sentido.
- La especificación está dirigida primero a quien aprende y usa el monorepo. El
  contrato, las restricciones y la evidencia necesaria para verificarlo siguen
  siendo normativos; no los ocultes en un prompt ni los sustituyas por detalles
  internos de delegación.
- Explica por qué existe el concepto, cómo funciona, qué garantiza y qué cuesta.
  Cuando haya algoritmos, estructuras o transformaciones, conecta el razonamiento
  con invariantes, terminación y complejidad bajo supuestos explícitos.
- Integra los aportes requeridos según el contenido: Computer Scientist para
  teoría y comprobaciones algorítmicas; Software Architect para contrato y
  abstracciones; Senior Software Developer y Language-Specific SME para
  viabilidad y adaptaciones verificables; SDET para casos y observabilidad; y
  Technical Writer para la explicación pedagógica. Documentation Architect
  mantiene estructura, navegación y enlaces. No es obligatorio invocar a todos
  en cada módulo ni se afirma una revisión que no ocurrió.
- Usa diagramas, secuencias de estados o tablas visuales si aclaran el modelo.
  Acompaña cada recurso visual con explicación textual accesible. Verifica que
  el formato se renderice en GitHub Pages; si no está confirmado, usa un esquema
  textual en un bloque de código. Un diagrama no reemplaza el ejemplo razonado.
- Las afirmaciones de implementación por lenguaje pertenecen a la guía de
  implementación o al README correspondiente, salvo cuando aclaren una
  restricción global del contrato. Los registros de auditoría describen
  verificaciones realizadas, no amplían retroactivamente la especificación.
- Si existen variantes algorítmicas o decisiones de representación relevantes,
  enlaza una guía complementaria en `docs/implementations/`. Esta compara la
  referencia con alternativas y explica las adaptaciones por características
  del lenguaje, con esquemas cuando aclaren el cambio. Identifica las opciones
  informativas que no cumplen algún requisito; no impone todas las variantes
  ni sustituye el contrato o los costes de la especificación.
- Conserva el propósito y nivel de la fase. Una plantilla uniforme no autoriza
  introducir estructuras, bibliotecas, operaciones ni algoritmos que el módulo
  no enseña.

- Keep the top-level sections and their order. Use suggested subsections where
  applicable and add topic-specific subsections inside the appropriate section;
  do not rename or omit the top-level anchors.
- Keep Spanish and English equivalent. Identifiers, algorithm names, and
  notation need not be translated, but their meaning must be explained.
- Address learners and monorepo users first. The contract, constraints, and
  evidence needed to verify it remain normative; do not hide them in a prompt or
  replace them with internal delegation details.
- Explain why the concept exists, how it works, what it guarantees, and what it
  costs. For algorithms, structures, and transformations, connect the reasoning
  to invariants, termination, and complexity under explicit assumptions.
- Integrate the relevant contributions: Computer Scientist for theory and
  algorithmic checks; Software Architect for contracts and abstractions; Senior
  Software Developer and Language-Specific SME for verifiable implementation
  feasibility and adaptations; SDET for cases and observability; Technical
  Writer for pedagogical explanation; Documentation Architect for structure,
  navigation, and links. Not every module requires every role, and do not claim
  a review that did not occur.
- Use diagrams, state sequences, or visual tables when they clarify the model.
  Give each visual an accessible textual explanation. Verify that its format
  renders on GitHub Pages; if unsupported or unverified, use a text diagram in
  a code block. A diagram does not replace a worked example.
- Language-specific implementation claims belong in an implementation guide or
  the relevant README unless they clarify a global contract constraint. Audit
  records report completed checks; they do not retroactively expand the
  specification.
- If there are relevant algorithmic variants or representation decisions, link
  a companion guide under `docs/implementations/`. It compares the reference
  with alternatives and explains adaptations to language characteristics,
  using sketches when they clarify the change. Identify informational options
  that do not meet a requirement; do not require every variant or replace the
  specification's contract or costs.
- Preserve the phase's purpose and level. A uniform template does not authorize
  introducing structures, libraries, operations, or algorithms the module does
  not teach.

---

## 🎯 Objetivo / Objective

| Español | English |
|---|---|
| [Qué aprenderá o podrá hacer la persona, y por qué este módulo ocupa este lugar en la progresión.] | [What the learner will understand or be able to do, and why this module belongs at this point in the progression.] |

## 🧭 Cómo leer este módulo / How to read this module

**ES:** Esta sección orienta a la persona lectora, no al agente que edita la
página. Resume los conocimientos previos, el recorrido recomendado y para qué
sirven los documentos complementarios. Distingue la especificación normativa
de una guía de implementación y de un registro de auditoría, si existen.

**EN:** This section guides the reader, not the agent editing the page. Summarise
prerequisites, a recommended reading path, and the purpose of companion
documents. Distinguish the normative specification from an implementation guide
and an audit record, if present.

> **ES:** [Si se empieza aquí, leer primero… Para comprender el modelo… Para ver
> cómo se expresa en un lenguaje…]
>
> **EN:** [Starting here, first read… To understand the model… To see how it is
> expressed in a language…]

## 🧠 Fundamento teórico y modelo conceptual / Theoretical foundation and conceptual model

### Conceptos y motivación / Concepts and motivation

Explica el problema o necesidad que representa el tema, los conceptos mínimos,
su propósito y la relación con módulos anteriores. Define los términos antes
de usarlos como si fueran conocidos.

Explain the problem or need represented by the topic, the minimum concepts,
their purpose, and their connection to earlier modules. Define terms before
treating them as familiar.

### Modelo y relaciones / Model and relationships

Describe la estructura, el flujo de datos o el estado que el lector debe poder
imaginar. Para una estructura, explica qué representa cada parte y cómo se
relacionan; para un algoritmo, qué problema reduce cada paso; para I/O, qué
frontera cruza la información.

Describe the structure, data flow, or state the reader should be able to
visualise. For a data structure, explain what each part represents and how they
relate; for an algorithm, what problem each step reduces; for I/O, which
boundary the information crosses.

**Esquema o diagrama / Sketch or diagram (cuando aporte claridad / when useful):**

```text
[Diagrama textual accesible, secuencia de estados o enlace a un recurso visual
versionado en el repositorio. / Accessible text diagram, state sequence, or
link to a visual asset versioned in the repository.]
```

### Ejemplo razonado / Worked example

Traza una entrada pequeña y realista paso a paso. Indica qué cambia, qué se
mantiene y por qué el resultado satisface el objetivo. Si el tema no transforma
datos, usa un ejemplo de interacción, ejecución o lectura pertinente.

Trace a small, realistic input step by step. State what changes, what remains
true, and why the result meets the goal. If the topic does not transform data,
use a relevant interaction, execution, or reading example.

### Invariantes, terminación y coste / Invariants, termination, and cost

Para cada algoritmo o proceso, explica la propiedad que se mantiene, por qué
cada paso la conserva, qué hace que el proceso termine y cómo se derivan los
costes. Declara las hipótesis relevantes: acceso, mutabilidad, tamaño de
entrada, distribución, asignaciones o almacenamiento auxiliar. Para un módulo
sin algoritmo no aplicable, explica la garantía conceptual y los límites
pertinentes en vez de forzar una cota artificial.

For each algorithm or process, explain the maintained property, why each step
preserves it, what ensures termination, and how costs follow. State relevant
assumptions: access, mutability, input size, distribution, allocations, or
auxiliary storage. For a module with no applicable algorithm, explain its
conceptual guarantee and relevant limits instead of forcing an artificial bound.

## 📝 Especificación / Specification

### Enunciado y contrato / Problem statement and contract

| Español | English |
|---|---|
| [Módulo, operaciones requeridas y comportamiento observable. Distingue ausencia, valores vacíos, éxito y fallo cuando aplique.] | [Module, required operations, and observable behaviour. Distinguish absence, empty values, success, and failure where applicable.] |

### Tipos, conceptos y operaciones / Types, concepts, and operations

Incluye las subsecciones que correspondan al módulo: tipos o ADT, operaciones,
entrada/salida, semántica, mutabilidad y propiedad, precondiciones,
representación, políticas, dependencias permitidas, alternativas o variantes.
Mantén estos temas bajo esta sección común, con encabezados descriptivos y
consistentes entre módulos.

Include the subsections relevant to the module: types or ADTs, operations,
input/output, semantics, mutability and ownership, preconditions,
representation, policies, permitted dependencies, alternatives, or variants.
Keep these topics under this common section, using descriptive headings
consistently across modules.

| Concepto u operación / Concept or operation | Comportamiento observable / Observable behaviour | Precondiciones o restricciones / Preconditions or constraints |
|---|---|---|
| `[nombre]` | `[qué garantiza]` | `[si aplica]` |

### Algoritmo, variantes y pseudocódigo / Algorithm, variants, and pseudocode

Presenta los pasos que hacen verificable el contrato. Declara qué variantes
forman parte del objetivo y cuáles son alternativas informativas. El
pseudocódigo es neutral respecto del lenguaje y no debe ocultar un requisito
observable ni introducir operaciones fuera del alcance.

Present the steps that make the contract verifiable. State which variants are
required and which are informative alternatives. Pseudocode is
language-independent and must neither hide observable requirements nor
introduce out-of-scope operations.

Si hay guía de implementación, enlázala aquí y en la orientación de lectura.
Separa alternativas algorítmicas de adaptaciones de representación o paradigma.

If there is an implementation guide, link it here and in the reading guidance.
Separate algorithmic alternatives from representation or paradigm adaptations.

```pseudocode
[Pseudocódigo pertinente al módulo, dividido en operaciones con nombres claros.]
```

### Representación, errores y adaptaciones / Representation, errors, and adaptations

Declara restricciones globales que los lenguajes deben respetar. Separa el
contrato compartido de las alternativas permitidas y de las adaptaciones
idiomáticas que cada README deberá justificar. No confundas una preferencia
con una imposibilidad del lenguaje.

State global constraints that language implementations must respect. Separate
the shared contract from permitted alternatives and from idiomatic adaptations
that each README must justify. Do not confuse a preference with a language
limitation.

## 🧪 Casos de prueba / Test Cases

Define escenarios observables derivados del contrato. Incluye casos normales,
límites, errores o ausencia cuando apliquen, y las invariantes o propiedades
que no basten con comprobar desde la salida final. Los casos son fuente para
la suite; no describas aquí detalles de runner particulares de un lenguaje.

Define observable scenarios derived from the contract. Include normal cases,
boundaries, errors or absence where applicable, and invariants or properties
that cannot be verified from final output alone. Cases are the suite's source;
do not describe language-specific runner details here.

| Caso / Case | Entrada o estado / Input or state | Resultado o propiedad esperada / Expected result or property |
|---|---|---|
| `[nombre]` | `[entrada]` | `[salida o propiedad]` |

## ✅ Criterios de aceptación / Acceptance Criteria

- [ ] **ES:** [Criterio observable, verificable y alineado con el contrato.]
      **EN:** [Observable, verifiable criterion aligned with the contract.]
- [ ] **ES:** [Restricción de implementación o evidencia necesaria, si forma
      parte del propósito del módulo.]
      **EN:** [Implementation constraint or required evidence, if it is part
      of the module's learning objective.]

Los criterios no deben introducir un contrato distinto ni duplicar cada fila
de casos. Separa lo que la suite puede verificar de las restricciones que
requieren revisar código.

Acceptance criteria must not introduce a different contract or duplicate every
case row. Distinguish what the suite can verify from constraints requiring code
review.

## 📂 Ubicación esperada / Expected Location

```text
programming_languages/
└── {language}/
    └── core/
        └── {phase}/
            └── {module}/
                ├── src/
                ├── test/
                └── README.md
```

Adapta el árbol a la estructura que realmente exige o admite este módulo.
Declara qué es obligatorio y qué es ilustrativo; no fijes nombres, archivos o
directorios que contradigan las convenciones del lenguaje documentadas.

Adapt the tree to the structure actually required or permitted by this module.
State what is mandatory and what is illustrative; do not prescribe names,
files, or directories that conflict with documented language conventions.

## 📚 Referencias / References

Incluye fuentes externas o internas verificables que fundamenten afirmaciones
teóricas o decisiones no evidentes. Para cada referencia, indica qué aporta.
Usa enlaces estables y no presentes una guía de implementación como autoridad
por encima de esta especificación.

Include verifiable internal or external sources that support theoretical claims
or non-obvious decisions. State what each source contributes. Use stable links
and do not present an implementation guide as authority over this specification.

| Fuente / Source | Aporte / Contribution |
|---|---|
| `[autor, título, sección o enlace]` | `[idea o afirmación respaldada]` |

## ▶️ Siguiente / Next

👉 Continúa con [`{next_specification}.md`]({relative_link}) — [siguiente concepto].
👉 Continue with [`{next_specification}.md`]({relative_link}) — [next concept].

*[← Volver a {fase}](./README.md) | [↑ Inicio / Home](../index.md)*
