---
layout: default
title: Plantilla de convenciones / Idioms template
nav_exclude: true
---

# {Language Name} — Convenciones e idioms / Idioms and conventions

**ES:** Ficha opcional de particularidades verificadas de `{lang}` que no
caben en los datos comunes ni en su familia. No sustituye la especificación,
el README del módulo ni la decisión del autor en una auditoría. No se crean
50 fichas por obligación.

**EN:** Optional record of verified `{lang}` specifics that fit neither
shared data nor its family. It does not replace the specification, module
README, or author's audit decision. Creating 50 records is not required.

## 1. Alcance y fuentes / Scope and sources

| Referencia / Reference | Contenido / Contents |
|---|---|
| [Familias / Families](PARADIGM_FAMILIES.md) | Enlace a la familia aplicable / Link to the applicable family |
| [Características / Characteristics](data/language_characteristics.tsv) | Fila de `{lang}`; no copiar sus valores / `{lang}` row; do not copy its values |
| [Nombres canónicos / Canonical names](data/canonical_names.tsv) | Traducción de conceptos / Concept translation |
| [Estado verificado / Verified state](data/idiomaticity_state.tsv) | Estado por lenguaje y módulo con fecha y commit / Per-language/module state with date and commit |
| Documentación oficial / Official documentation | `{verified URL}` |

**ES:** Indica el alcance y la fecha de la comprobación. Un ejemplo de un
módulo anterior no prueba que todos los módulos o runtimes se comporten igual.
Los comandos de inicialización y pruebas pertenecen al catálogo del tooling;
los comandos realmente usados pertenecen al README y a la evidencia.

**EN:** State verification scope and date. An earlier module's example does
not prove that all modules or runtimes behave alike. Initialization and test
commands belong to the tooling catalogue; commands actually used belong to
the README and evidence.

## 2. Perfil y particularidades / Profile and specifics

**ES:** Explica brevemente la filosofía o limitación relevante, con una
fuente oficial o evidencia existente. Incluye solo lo que aporta respecto
a la familia y los TSV. Si no hay contenido adicional, no crees esta ficha.

**EN:** Briefly explain the relevant philosophy or limitation, with an
official source or existing evidence. Include only additions to the family
and TSVs. If there is no additional content, do not create this record.

| Particularidad / Specific | Alcance verificado / Verified scope | Fuente / Source |
|---|---|---|
| `{description}` | `{module, runtime or representation}` | `{source or evidence link}` |

## 3. Adaptaciones de representación / Representation adaptations

**ES:** Incluye, si aportan, ejemplos mínimos de nombres, construcción,
acceso, encapsulación o gestión de memoria. No conviertas un ejemplo en API
obligatoria para todos los módulos. La especificación y la fase gobiernan
los fallos: `Option`/`Maybe` no se añaden por preferencia antes de su fase,
pero pueden ser necesarios para distinguir ausencia de valores válidos
según la regla de [adaptaciones](../AGENT_Template.md).

**EN:** Where useful, include minimal naming, construction, access,
encapsulation, or memory-management examples. Do not turn an example into
a mandatory API for all modules. Specification and phase govern failures:
do not add `Option`/`Maybe` by preference before their phase, but they may
be necessary to distinguish absence from valid values under the
[adaptation rule](../AGENT_Template.md).

```text
{Minimal example; replace this fence's language if appropriate.}
```

**ES:** Los costes reales, indicadores de fallo y organización de pruebas
se justifican por módulo en su README. La ficha explica la causa compartida,
no duplica tablas de operaciones, suites o costes.

**EN:** Justify actual costs, failure indicators, and test organization per
module in its README. This record explains shared causes rather than
duplicating operation, suite, or cost tables.

## 4. Referencias a decisiones verificadas / Verified decision references

| Módulo / Module | Particularidad / Specific | Declaración o aceptación / Declaration or acceptance |
|---|---|---|
| `{module}` | `{short explanation}` | `{module README or audit decision link}` |

**ES:** La adaptación concreta vive en el README de Nivel 3; su aceptación
histórica y comprobaciones viven en el registro de auditoría. Si el módulo
no existe, el registro documenta la excepción y esta ficha lo enlaza: no se
inventa un README. No copies niveles, contadores, commits ni fechas del TSV
como si fueran un segundo estado vigente.

**EN:** Concrete adaptations live in the Level 3 README; historical
acceptance and checks live in the audit record. If a module does not exist,
the record documents the exception and this page links to it: do not invent
a README. Do not copy TSV levels, counts, commits, or dates as a second
current state.

## 5. Referencias / References

- [Política de desviaciones / Deviation policy](DEVIATION_POLICY.md)
- [Guía de agentes / Agent guide](../AGENT_Template.md)
- [Ciclo de auditoría / Audit workflow](../AUDIT_WORKFLOW.md)
- `{Official sources actually consulted}`

## Validación de la ficha / Record validation

- [ ] Aporta contenido que no está ya en la familia o los TSV / Adds content beyond the family or TSVs.
- [ ] Distingue capacidad verificada de preferencia y ejemplo / Distinguishes verified capability from preference and example.
- [ ] Enlaza declaraciones y decisiones sin duplicar su estado / Links declarations and decisions without duplicating state.
- [ ] No amplía contratos, costes ni permisos de la fase / Does not expand contracts, costs, or phase permissions.
- [ ] Mantiene equivalencia bilingüe y enlaces válidos / Maintains bilingual equivalence and valid links.
