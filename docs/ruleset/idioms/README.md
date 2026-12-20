---
layout: default
title: Convenciones por lenguaje / Per-language conventions
nav_exclude: true
---

# 🗣️ Convenciones por lenguaje / Per-language conventions

**ES:** Esta carpeta guarda fichas **a demanda** de particularidades verificadas que no caben en la familia ni en los TSV. La adaptación concreta se declara en el README del módulo; la aceptación del autor y su evidencia se registran en la auditoría. La ficha explica causas compartidas y enlaza esas fuentes, no las sustituye.

**EN:** This folder holds **on-demand** records of verified specifics that fit neither the family nor the TSVs. Concrete adaptations are declared in the module README; author acceptance and evidence are recorded in the audit. The record explains shared causes and links those sources rather than replacing them.

---

## 📁 Convención de nombres / Naming convention

```text
docs/ruleset/idioms/
├── README.md      # Esta guía y el índice / This guide and the index
└── {lang}.md      # Una ficha por lenguaje / One record per language
```

- La ficha se escribe desde [`Idioms_Template.md`](../Idioms_Template.md) y vive en `docs/ruleset/idioms/{lang}.md`, con el nombre del lenguaje tal como aparece en `.gitmodules`.
- **Los datos del lenguaje no se repiten aquí**: los nombres canónicos, los 11 ejes y la traducción concepto → nombre viven en los TSV de [`data/`](../data/), y el comando de pruebas y el verificador, en el catálogo del tooling.
- El nivel de cada `(lenguaje, módulo)` **tampoco** se copia aquí: vive en `data/idiomaticity_state.tsv`. La ficha explica **por qué** está donde está.
- Una auditoría no obliga a crear una ficha: se crea solo si hay contenido adicional a la familia o los TSV. No se crean las 50 de golpe.

**EN:** The record is written from [`Idioms_Template.md`](../Idioms_Template.md) and lives at `docs/ruleset/idioms/{lang}.md`, named after the language as it appears in `.gitmodules`. The language facts are **not** repeated here: canonical names, the 11 axes and the concept → name translation live in the TSVs under [`data/`](../data/), and the test command and verifier live in the tooling catalogue. Per-module state is not copied either. An audit does not require a record: create one only for content beyond the family or TSVs, not all 50 at once.

---

## ✍️ Qué declara una ficha / What a record declares

| Sección / Section | Qué lleva / What it holds |
|---|---|
| Convenciones / Conventions | Constructor, nombres, indicador de fallo, acceso, encapsulación: el *cómo* idiomático del lenguaje |
| Rarezas / Peculiarities | Lo que el lenguaje **obliga** y no se puede evitar (imports para comparar, ausencia de un mecanismo, límites reales de la toolchain) |
| Causas compartidas / Shared causes | Particularidades verificadas, alcance y fuentes; sin duplicar desviaciones concretas / Verified specifics, scope, and sources; no duplication of concrete deviations |
| Notas por módulo / Per-module notes | Enlaces a declaraciones del README y decisiones de auditoría / Links to README declarations and audit decisions |

**ES:** La severidad 🟢 `informational` o 🟡 `warning` **no baja** al lenguaje del pase: se documenta y se sigue. Una 🟠 `structural` o 🔴 `blocking` **sí** dispara un `align` —o queda como deuda aceptada por el autor, por escrito—. El árbol de decisión está en [`DEVIATION_POLICY.md`](../DEVIATION_POLICY.md) y el ciclo entero, en [`AUDIT_WORKFLOW.md`](../../AUDIT_WORKFLOW.md).

**EN:** A 🟢 `informational` or 🟡 `warning` severity does **not** hold the language back in the pass: it is documented and the pass moves on. A 🟠 `structural` or 🔴 `blocking` one **does** trigger an `align` —or stays as debt accepted by the author, in writing—. The decision tree is in [`DEVIATION_POLICY.md`](../DEVIATION_POLICY.md) and the whole cycle in [`AUDIT_WORKFLOW.md`](../../AUDIT_WORKFLOW.md).

---

## 📚 Índice / Index

| Lenguaje / Language | Ficha / Record | Alcance histórico documentado / Documented historical scope |
|---|---|---|
| `elm` | [`elm.md`](elm.md) | Salida por `Debug.log`, aceptada en la auditoría de `hello_world` / `Debug.log` output, accepted in the `hello_world` audit |
| `grain` | [`grain.md`](grain.md) | Ausencia de `hello_user`, aceptada en su auditoría por la limitación de stdin observada / Missing `hello_user`, accepted in its audit due to the observed stdin limitation |

**ES:** Existen dos fichas. Sus decisiones históricas no equivalen a una nueva comprobación de capacidades actuales. El estado por módulo, fecha y commit se consulta en [`idiomaticity_state.tsv`](../data/idiomaticity_state.tsv); la cobertura de ese archivo no demuestra que todos los READMEs estén alineados con la plantilla vigente.

**EN:** Two records exist. Their historical decisions are not a new verification of current capabilities. Consult [`idiomaticity_state.tsv`](../data/idiomaticity_state.tsv) for per-module state, date, and commit; its coverage does not prove all READMEs follow the current template.

---

## 🔗 Relación con otras normas / Relation to other policies

| Documento / Document | Qué manda / What it governs |
|---|---|
| [`Idioms_Template.md`](../Idioms_Template.md) | La plantilla de la ficha y sus secciones obligatorias |
| [`DEVIATION_POLICY.md`](../DEVIATION_POLICY.md) | Severidad, aceptabilidad de una desviación y dónde vive cada una |
| [`IDIOMATICITY_LEVELS.md`](../IDIOMATICITY_LEVELS.md) | La escala de 4 niveles y el cálculo por 9 ejes |
| [`AUDIT_WORKFLOW.md`](../../AUDIT_WORKFLOW.md) | El ciclo: pase, `align` y cierre, con su reparto por roles |
