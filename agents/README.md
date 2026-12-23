---
name: callers
description: Llamados del autor y alcance de cada encargo reutilizable
role_catalog: docs/AGENT_ROLES.md
---

# 🗣️ Llamados del autor / Author callers

**ES:** Esta carpeta guarda los encargos reutilizables del agente. El autor los
invoca con **llamados** cortos; este documento es la fuente única de ese
vocabulario y del alcance de cada uno. El detalle de cada encargo sigue en su
prompt: esta tabla no añade permisos ni alcance que el prompt no fije.

**EN:** This folder holds the agent's reusable assignments. The author invokes
them with short **callers**; this document is the single source for that
vocabulary and for each caller's scope. The fine print stays in each prompt:
this table grants no permission or scope the prompt does not set.

---

## 📋 Tabla de llamados / Callers

| Llamado / Caller | Encargo / Assignment | Qué autoriza / What it authorises | Qué no hace / What it does not do |
|---|---|---|---|
| `genera {función/método/proc}` | [`idiomatic_stub.prompt.md`](idiomatic_stub.prompt.md) | Solo el **stub** de la pieza nombrada: firmas idiomáticas y sus auxiliares, con los comentarios del pseudocódigo que fija la fase y el módulo | No implementa algoritmos, no escribe tests ni README; no pone en verde una suite con valores de relleno |
| `revisa [{función/método/proc}]` | Lectura del módulo y de [`DEVIATION_POLICY.md`](../docs/ruleset/DEVIATION_POLICY.md) | Analizar toda la implementación o la pieza nombrada: idiomaticidad, corrección e imports adecuados | **No corrige**; entrega hallazgos y pide permiso |
| `corrige [{función/método/proc}]` | [`implementation.prompt.md`](implementation.prompt.md) | Aplicar correcciones en la pieza nombrada o en todo el módulo | Es el **único** llamado que autoriza modificar código; no se deduce de `revisa` ni de `realiza implementación` si el cierre trae defectos nuevos |
| `realiza implementación` | [`implementation.prompt.md`](implementation.prompt.md) | Revisar, corregir y completar la implementación del módulo asignado, con su suite y su checklist técnica | No ejecuta `evidence`, `validate`, documentación posterior ni roadmap |
| `cierra` (o `realiza…` que lo indique) | [`implementation_closure.prompt.md`](implementation_closure.prompt.md) | Comprobar la checklist técnica de implementación y avisar que se puede avanzar a `evidence` | No ejecuta `evidence` ni `validate`, no genera README ni índices, no actualiza TSV, roadmap o checklist de cierre |
| *(sin llamado corto todavía)* / *(no short caller yet)* | [`documentation.prompt.md`](documentation.prompt.md) | Documentación y revisión editorial del monorepo y de sus submódulos, con petición explícita | No forma parte de los tres enfoques de implementación; el cierre técnico no la autoriza |

**ES:** El pase de auditoría no vive en esta carpeta: su encargo es
[`docs/audits/audit.prompt.md`](../docs/audits/audit.prompt.md) y su ciclo,
[`docs/AUDIT_WORKFLOW.md`](../docs/AUDIT_WORKFLOW.md).

**EN:** The audit pass is not in this folder: its assignment is
`docs/audits/audit.prompt.md` and its cycle is `docs/AUDIT_WORKFLOW.md`.

---

## 🧱 Límites que no cambian con el llamado / Standing limits

**ES:**

1. **Sin `corrige` no se toca código de implementación.** `revisa` informa con
   `fuente/regla → evidencia → impacto → corrección propuesta`, indicando
   archivo y operación, y pregunta antes de arreglar.
2. **`genera` no adelanta trabajo.** Escribe declaraciones, esqueletos y
   comentarios; no algoritmos, no tests, no documentación de módulo.
3. **`realiza implementación` no cierra el paso.** Su salida es el aviso de
   avance a `evidence` del cierre de implementación, no el cierre del roadmap.
4. **`cierra` no publica.** Con la checklist técnica conforme, avisa que se
   puede avanzar; `evidence`, `validate` y la documentación posterior los decide
   el autor con glot.
5. **Commits, `git push`, punteros, `docs/ROADMAP.md` y
   `docs/ROADMAP_UPDATE_CHECKLIST.md`**: los hace el autor, salvo petición
   explícita del llamado (ver [`AGENTS.md`](../AGENTS.md)).
6. **Una apertura reemplaza el contexto, no los archivos.** Al pasar de
   lenguaje, el anterior se da por cerrado y no se sigue trabajando en él.

**EN:**

1. **No `corrige`, no code change.** `revisa` reports with
   `rule/source → evidence → impact → proposed fix`, naming file and operation,
   and asks before fixing.
2. **`genera` does not run ahead.** Declarations, skeletons and comments only;
   no algorithms, tests, or module documentation.
3. **`realiza implementación` does not close the step.** Its output is the
   readiness notice of the implementation closure, not the roadmap closure.
4. **`cierra` does not publish.** With the technical checklist passing it
   reports readiness; `evidence`, `validate` and later documentation are the
   author's call with glot.
5. **Commits, `git push`, pointers, `docs/ROADMAP.md` and the closure
   checklist** are the author's, unless a caller asks for them explicitly (see
   `AGENTS.md`).
6. **A new opening replaces the context, not the files.** Moving to another
   language closes the previous one; do not keep working on it.

---

## ✍️ Ejemplos / Examples

```text
genera quick_sort            -> firmas y esqueletos de quick_sort y sus auxiliares
revisa                       -> análisis de todo el módulo, sin tocar nada
revisa heap_sort             -> análisis de heap_sort
corrige                      -> corrige los hallazgos pendientes del módulo
corrige merge_sort           -> corrige solo merge_sort
realiza implementación       -> revisa, corrige y completa la implementación
cierra                       -> checklist técnica y aviso para avanzar a evidence
```

**ES:** Si un llamado no dice la pieza, se entiende **todo el módulo**; si la
nombra, el trabajo se limita a ella. Un llamado ambiguo se pregunta antes de
actuar.

**EN:** A caller with no piece named means **the whole module**; when it names
one, the work is limited to it. An ambiguous caller is clarified before acting.

---

## 🔗 Relación con otras normas / Relation to other policies

- [`AGENTS.md`](../AGENTS.md) — límites de actuación del monorepo.
- [`docs/AGENT_ROLES.md`](../docs/AGENT_ROLES.md) — catálogo de roles.
- [`docs/AGENT_Template.md`](../docs/AGENT_Template.md) — autoridad por aspecto.
- [`docs/WORKFLOW.md`](../docs/WORKFLOW.md) — ciclo de trabajo de un módulo.
- [`docs/ruleset/DEVIATION_POLICY.md`](../docs/ruleset/DEVIATION_POLICY.md) —
  qué es desviación y cuándo se acepta.
