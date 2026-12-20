---
layout: default
title: Convenciones de Grain / Grain idioms
nav_exclude: true
---

# 🗣️ Grain — Convenciones e Idioms / Idioms and Conventions

> **ES:** Ficha de particularidades de `grain` observadas en sus auditorías históricas. No sustituye el README del módulo ni el registro de aceptación. Esta revisión documental no comprueba de nuevo las capacidades de stdin del runtime actual.
>
> **EN:** Record of `grain` specifics observed in historical audits. It does not replace the module README or acceptance record. This documentation review does not recheck the current runtime's stdin capabilities.

---

## 📇 Ficha rápida / Quick reference

| Campo / Field | Valor / Value |
|---------------|---------------|
| **Nombre / Name** | Grain |
| **Código / Code** | `grain` |
| **Repositorio / Repository** | `git@github.com:yorche3/grain.git` |

**ES:** Los datos del lenguaje no se repiten aquí: viven en los TSV de `data/`. El nivel de cada `(lenguaje, módulo)` vive en `data/idiomaticity_state.tsv`.

**EN:** The language facts are not repeated here: they live in the TSVs under `data/`. Each `(language, module)` level lives in `data/idiomaticity_state.tsv`.

---

## 🧩 Rarezas / Peculiarities

**ES:** Lo que el lenguaje **obliga** y no se puede evitar:

**EN:** What the language **forces** and cannot be avoided:

1. **Sin lectura de entrada estándar.** Grain se compila a WebAssembly y **no ofrece stdin**, así que un programa interactivo (leer un nombre y responder) no se puede escribir con la biblioteca estándar: no hay `readLine` ni equivalente y el runtime no expone la entrada estándar.
   / **No standard input.** Grain compiles to WebAssembly and **offers no stdin**, so an interactive program (read a name, answer it) cannot be written with the standard library: there is no `readLine` or equivalent and the runtime does not expose standard input.
2. **El módulo interactivo no existe.** Por lo anterior, `core/foundations/hello_user` no está implementado en `grain` —solo `helloworld`, `numbers` y `unit_test`—, y así queda **aceptado por el autor** en el registro de auditoría de `hello_user`.
   / **The interactive module does not exist.** For that reason `core/foundations/hello_user` is not implemented in `grain` —only `helloworld`, `numbers` and `unit_test`— and it stays **accepted by the author** in the `hello_user` audit record.

---

## ⚠️ Desviaciones del pseudocódigo canónico / Deviations from the canonical pseudocode

**ES:** Ninguna: no hay código que se aparte del pseudocódigo, porque el módulo interactivo no se puede implementar en este lenguaje. Es una limitación **del lenguaje**, no del módulo, y queda declarada aquí y aceptada en el registro.

**EN:** None: there is no code deviating from the pseudocode, because the interactive module cannot be implemented in this language. It is a **language** limitation, not a module one, and it is declared here and accepted in the record.

---

## 📝 Notas por módulo / Per-module notes

| Módulo / Module | Decisión histórica / Historical decision |
|---|---|
| `hello_world` | Comando del README corregido en [auditoría 01](../../audits/01_Audited_Hello_World.md) / README command corrected in audit 01 |
| `hello_user` | Ausencia aceptada por la limitación de stdin observada en [auditoría 02](../../audits/02_Audited_Hello_User.md) / Absence accepted due to the stdin limitation observed in audit 02 |

**ES:** El estado, fecha y commit por módulo se consultan en
[`idiomaticity_state.tsv`](../data/idiomaticity_state.tsv).

**EN:** Consult [`idiomaticity_state.tsv`](../data/idiomaticity_state.tsv)
for per-module state, date, and commit.

---

## 🔗 Referencias / References

| Documento / Document | Qué aporta / What it provides |
|----------------------|-------------------------------|
| [`IDIOMATICITY_LEVELS.md`](../IDIOMATICITY_LEVELS.md) | La escala de 4 niveles / The 4-level scale |
| [`DEVIATION_POLICY.md`](../DEVIATION_POLICY.md) | Severidad y dónde vive cada desviación / Severity and where each deviation lives |
| [`AUDIT_WORKFLOW.md`](../../AUDIT_WORKFLOW.md) | El ciclo: pase, `align` y cierre / The cycle: pass, `align` and closure |
