---
layout: default
title: Política de desviaciones / Deviation policy
nav_exclude: true
---

# ⚠️ Política de Desviaciones / Deviation Policy

> **ES:** Este documento define **qué cuenta como desviación**, **cuándo está permitida**, **dónde se documenta** y **cómo se valida**. Es el complemento operativo del `PSEUDOCODE_CONVENTION.md`: allí se fijó el contrato canónico, aquí se define cómo registrar la distancia entre ese contrato y la implementación real. Sin este documento, la auditoría sería una opinión; con él, es un procedimiento.
>
> **EN:** This document defines **what counts as a deviation**, **when it is allowed**, **where it is documented** and **how it is validated**. It is the operational complement of `PSEUDOCODE_CONVENTION.md`: the canonical contract was set there, here we define how to record the distance between that contract and the real implementation. Without this document, the audit would be an opinion; with it, it is a procedure.

---

## 🎯 Qué es una desviación / What is a deviation

> **ES:** El **pseudocódigo esperado por familia** —la capa que dice qué se puede escribir en cada grupo de lenguajes— vive en [`PARADIGM_FAMILIES.md`](PARADIGM_FAMILIES.md). Este documento define qué hacer cuando una implementación aún se aleja de él.
>
> **EN:** The **expected pseudocode per family** —the layer stating what can be written in each group of languages— lives in [`PARADIGM_FAMILIES.md`](PARADIGM_FAMILIES.md). This document defines what to do when an implementation still departs from it.

**ES:** Una **desviación** es cualquier diferencia entre el pseudocódigo canónico (definido en `PSEUDOCODE_CONVENTION.md`) y una implementación real, en cualquiera de estos aspectos:

**EN:** A **deviation** is any difference between the canonical pseudocode (defined in `PSEUDOCODE_CONVENTION.md`) and a real implementation, in any of these aspects:

1. **Nombre** de un concepto (`constructor`, `size`, `empty`, etc.).
2. **Representación** de un valor (fallo, ausencia, enlace).
3. **Construcción** de una instancia (`init`, `new`, `apply`, etc.).
4. **Mutabilidad** de una operación (muta vs devuelve copia).
5. **Complejidad** declarada de una operación.
6. **Encapsulación** de la representación (visible vs oculta).
7. **Mecanismo de fallo** (Option, Result, null, sentinel, etc.).

**ES:** Una desviación **no es** automáticamente un defecto. Los lenguajes tienen idiosincrasias y una desviación puede ser **la forma correcta** de expresar el contrato en ese lenguaje. Lo que sí es un defecto es **no documentarla**.

**EN:** A deviation is **not** automatically a defect. Languages have idiosyncrasies and a deviation may be **the correct way** to express the contract in that language. What is a defect is **not documenting it**.

---

## 🧭 Principio rector / Governing principle

**ES:** La jerarquía normativa única está en [`../AGENT_Template.md`](../AGENT_Template.md):
`{spec}` manda en el contrato; la fase fija mecanismos permitidos; las
capacidades verificadas del lenguaje determinan cómo expresarlos; y tanto
`PARADIGM_FAMILIES.md` como `docs/implementations/` y las bases homologadas
orientan la forma, **sin** prevalecer sobre `{spec}` ni sobre las capacidades
reales del lenguaje. Tener un mecanismo nativo no obliga a introducirlo antes de
su fase; una preferencia de la comunidad no demuestra que otra representación sea
imposible. Si fuentes de igual o mayor rango son incompatibles, se reporta el
bloqueo al autor (Tech Lead) antes de cambiar el artefacto.

**EN:** The single normative hierarchy is in [`../AGENT_Template.md`](../AGENT_Template.md):
`{spec}` governs the contract; the phase sets allowed mechanisms; verified
language capabilities determine expression; and `PARADIGM_FAMILIES.md`,
`docs/implementations/`, and homologated references guide form **without**
overriding `{spec}` or actual language capabilities. A native mechanism need not
be introduced before its phase; a community preference does not prove another
representation impossible. Report incompatible authoritative sources to the
author (Tech Lead) before changing the affected artefact.

**ES:** La desviación documentada es **contrato verificable**; la desviación silenciosa es **deuda oculta**.

**EN:** A documented deviation is **verifiable contract**; a silent deviation is **hidden debt**.

**ES:** Por eso este documento define tres cosas inseparables:

**EN:** That is why this document defines three inseparable things:

1. **Cuándo** una desviación es aceptable (sección "Aceptabilidad").
2. **Cómo** se documenta (sección "Plantilla").
3. **Cómo** se valida que está documentada (sección "Validación").

**ES:** Sin las tres, no hay política.

**EN:** Without all three, there is no policy.

---

## 📂 Categorías de desviación / Deviation categories

**ES:** Hay **seis categorías**. Cada una tiene un tratamiento distinto: algunas se toleran siempre, otras solo con justificación, otras nunca.

**EN:** There are **six categories**. Each has a different treatment: some are always tolerated, others only with justification, others never.

### C1 — Desviación de nombre / Naming deviation

**ES:** El concepto se llama distinto al pseudocódigo, pero la semántica es idéntica. Es la más común y la más tolerable.

**EN:** The concept has a different name than the pseudocode, but the semantics are identical. This is the most common and most tolerable.

**Ejemplos legítimos:**

- `size` en pseudocódigo → `len()` en Rust (convención del lenguaje).
- `empty` en pseudocódigo → `empty?` en Ruby (sufijo del lenguaje).
- `constructor` en pseudocódigo → `new` en C#, `T.new` en Ruby, `make-T` en Scheme.

**ES:** **Tratamiento:** permitida. No baja el nivel de idiomaticidad si el nombre es el que el lenguaje usa.

**EN:** **Treatment:** allowed. Does not lower the idiomaticity level if the name is the one the language uses.

### C2 — Desviación de representación / Representation deviation

**ES:** El valor se representa con un mecanismo distinto al canónico pero el contrato observable se preserva.

**EN:** The value is represented with a mechanism different from the canonical one but the observable contract is preserved.

**Ejemplos legítimos:**

- `absent` → `None` en Python (idiomático del lenguaje).
- `absent` → `nil` en Ruby (idiomático del lenguaje).
- `absent` → `{}` en Tcl (idiomático del lenguaje).
- `int?` en C# en vez de `Option<int>` (el lenguaje no tiene Option nativo).

**Ejemplos NO legítimos (van contra la representación declarada):**

- `absent` → `-1` cuando el contrato exige un opcional, el tipo no representa `-1` o este colisiona con un resultado válido.
- `absent` → `null` cuando el tipo o el contrato no lo admite; que el lenguaje lo desaconseje no basta por sí solo para prohibirlo.
- `absent` → `fatalError` en Swift `init` (rompe la construcción).

**ES:** **Tratamiento:** permitida si respeta contrato, fase y tipo de retorno.
Por ejemplo, un centinela `-1` representable y exigido por el contrato no es un
defecto por existir Option/Maybe en el lenguaje. Los opcionales internos para
enlaces no obligan a envolver los resultados públicos. Cuando el lenguaje no
tiene otro modo de comparar o distinguir `absent` de una entrada/salida válida
(como `[]`), se admite `Option`/`Maybe` o representación etiquetada **por
restricción del lenguaje** y se documenta como adaptación (no por preferencia
antes de Fase 4). Omitir un caso solo es válido bajo la cláusula de adaptación
de la especificación y con su justificación; si no está autorizado, se solicita
decisión al autor.

**EN:** **Treatment:** allowed when consistent with contract, phase and return
type. A representable `-1` sentinel required by the contract is not a defect
merely because Option/Maybe exists. Internal optional links do not require wrapped
public results. When the language has no other way to compare or distinguish
`absent` from a valid/empty value (such as `[]`), `Option`/`Maybe` or a tagged
representation is allowed **by language restriction** and documented as an
adaptation (never by style before Phase 4). Omit a case only under the
specification's adaptation clause, with justification; otherwise request an
author decision.

### C3 — Desviación de construcción / Construction deviation

**ES:** La forma de crear una instancia difiere del pseudocódigo, o está rota.

**EN:** The way to create an instance differs from the pseudocode, or is broken.

**Ejemplos legítimos:**

- `init` en pseudocódigo → `new T()` en C# (keyword).
- `init` en pseudocódigo → `T(v)` en Kotlin (constructor property).
- `init` en pseudocódigo → `T::new(v)` en Rust (factory).
- `init` en pseudocódigo → `make-T` en Scheme (convención Lisp).

**Ejemplos NO legítimos (construcción rota):**

- `init` que devuelve `nil`/`undefined`/`null`.
- `init` que lanza `fatalError`.
- `init` en ooRexx que devuelve un valor (rompe `new`).
- Constructor ausente cuando el lenguaje exige uno.

**ES:** **Tratamiento:** permitida la forma idiomática; prohibida cualquier forma que impida instanciar.

**EN:** **Treatment:** the idiomatic form is allowed; any form preventing instantiation is forbidden.

### C4 — Desviación de mutabilidad / Mutability deviation

**ES:** Una operación muta cuando el pseudocódigo dice "devuelve copia", o viceversa.

**EN:** An operation mutates when the pseudocode says "returns a copy", or vice versa.

**Ejemplos legítimos:**

- En un lenguaje inmutable (V2), `set_next` se convierte en `with_next` (devuelve copia).
- En un lenguaje mutable (V1), `with_next` se convierte en `set_next` (muta).
- En V3 (mixto), la elección se documenta y se justifica por módulo.

**Ejemplos NO legítimos:**

- Mutar en un lenguaje funcional sin declararlo (viola el contrato de pureza).
- Devolver copia en un lenguaje mutable cuando el pseudocódigo dice "mutación in-place" (rompe la expectativa del llamador).

**ES:** **Tratamiento:** permitida la adaptación coherente con el paradigma del lenguaje; prohibida la mezcla incoherente.

**EN:** **Treatment:** adaptation consistent with the language's paradigm is allowed; incoherent mixing is forbidden.

### C5 — Desviación de complejidad / Complexity deviation

**ES:** La operación tiene una complejidad distinta a la declarada en la spec.

**EN:** The operation has a different complexity than the one declared in the spec.

**Ejemplos legítimos:**

- `insertTail`/`enqueue` en lenguajes inmutables: O(n) en vez de O(1) porque la cadena debe reconstruirse.
- `LinkedList` sin puntero a `tail` en lenguajes sin reference semantics: O(n) en vez de O(1).
- `delete` en una lista sin índice: O(n) (ya es la spec).

**Ejemplos NO legítimos:**

- Cambiar O(n) a O(n²) sin justificación.
- Declarar O(1) cuando la implementación real es O(n) (mentir en el README).

**ES:** **Tratamiento:** una complejidad distinta requiere autorización de la
especificación o decisión explícita del autor, además de declararse en el README
con justificación y alternativa descartada cuando aplique. Documentar un coste
superior no elimina un incumplimiento del techo exigido.

**EN:** **Treatment:** a different complexity requires specification permission
or an explicit author decision, as well as a README declaration with justification
and a discarded alternative where applicable. Documenting a higher cost does
not cure a breach of the required bound.

### C6 — Desviación de encapsulación / Encapsulation deviation

**ES:** La representación interna es visible cuando el pseudocódigo dice "oculta".

**EN:** The internal representation is visible when the pseudocode says "hidden".

**Ejemplos legítimos:**

- Zig: no tiene `private` de campos. Los campos son públicos; la convención se documenta.
- Scheme: `define-record-type` sin setter deja los campos visibles por el accessor. La encapsulación es por no exponer setters.
- Lua: las tablas son transparentes; la encapsulación se hace con metatables o por convención.
- Common Lisp: los campos de `defstruct` se alcanzan por sus accesores y el tipo queda visible si se exporta el símbolo; la encapsulación se hace no exportando, o con `defclass` y `:reader`/`:accessor` cuando el contrato la pide.

**Ejemplos NO legítimos:**

- Exponer campos `pub` en Rust/C#/Kotlin cuando la spec dice "representación oculta".
- Devolver la referencia interna mutable desde un getter en un lenguaje inmutable.
- `#field` en JS/TS accesible desde otro módulo (no puede pasar, pero conceptualmente).

**ES:** **Tratamiento:** permitida cuando el lenguaje **no tiene** un mecanismo de encapsulación adecuado, y se documenta la convención; prohibida cuando el lenguaje sí lo tiene y no se usa. **Excepción normativa:** los helpers mínimos de inspección o paso que una especificación autorice o exija explícitamente para que `test/` verifique invariantes internas (por ejemplo, nodos del árbol rojo-negro o pasos de `heap_build`/`sift_down`) **no** cuentan como desviación C6 ni como API de dominio extra si mantienen los campos/nodos encapsulados frente a mutaciones indebidas y se documentan en el README.

**EN:** **Treatment:** allowed when the language **lacks** a suitable encapsulation mechanism, and the convention is documented; forbidden when the language has one and it is not used. **Normative exception:** minimal inspection or step helpers explicitly authorized or required by a specification so `test/` can verify internal invariants (for example, red-black tree nodes or `heap_build`/`sift_down` steps) do **not** count as a C6 deviation or extra domain API when they keep fields/nodes protected from improper mutation and are documented in the README.

---

## 🎚️ Niveles de severidad / Severity levels

**ES:** Cada desviación tiene un nivel de severidad que determina su impacto en el nivel de idiomaticidad (ver `IDIOMATICITY_LEVELS.md`).

**EN:** Each deviation has a severity level that determines its impact on the idiomaticity level (see `IDIOMATICITY_LEVELS.md`).

| Severidad | Impacto | Ejemplo |
|-----------|---------|---------|
| 🟢 `informational` | No baja nivel. Nombre idiomático distinto. | `len` en vez de `size` en Rust |
| 🟡 `warning` | Baja de `idiomatic` a `mostly-idiomatic`. Nombre no idiomático pero funcional. | `getValue()` en Kotlin en vez de `value` |
| 🟠 `structural` | Baja de `mostly-idiomatic` a `transitional`. Cambia una decisión de diseño. | `init()` como método en vez de constructor |
| 🔴 `blocking` | Baja a `workaround`. Rompe el contrato o usa mecanismos peligrosos. | `*mut Node` en Rust, `fatalError` en `init` de Swift |

**ES:** La severidad se asigna **por desviación**, no por categoría. Una desviación de nombre puede ser 🟢 o 🟡 según si el nombre es el idiomático del lenguaje.

**EN:** Severity is assigned **per deviation**, not per category. A naming deviation may be 🟢 or 🟡 depending on whether the name is the language's idiomatic one.

---

## ✅ Aceptabilidad de una desviación / Deviation acceptability

**ES:** Antes de documentar una desviación, se decide si es aceptable. El siguiente árbol de decisión es la regla.

**EN:** Before documenting a deviation, one decides whether it is acceptable. The following decision tree is the rule.

```text
¿La desviación cambia la semántica observable del contrato?
├── SÍ → 🔴 NO aceptable. Es un defecto, no una desviación.
└── NO ↓

¿El lenguaje tiene un mecanismo nativo permitido por la fase y compatible con el contrato que evita la desviación?
├── SÍ → Usarlo, salvo adaptación autorizada; no confundir preferencia con imposibilidad.
└── NO ↓

¿La desviación cambia la complejidad declarada?
├── SÍ → ¿Está autorizada y documentada con justificación y alternativa descartada?
│       ├── SÍ → 🟠 Aceptable con documentación.
│       └── NO → 🔴 NO aceptable. Solicitar decisión antes de continuar.
└── NO ↓

¿La desviación usa un mecanismo peligroso (unsafe, @Suppress, fatalError)?
├── SÍ → ¿Está aislado, justificado y con plan de retirada?
│       ├── SÍ → 🟠 Aceptable con documentación (deuda técnica).
│       └── NO → 🔴 NO aceptable.
└── NO ↓

¿La desviación afecta la construcción?
├── SÍ → 🟠 Aceptable si la construcción es idiomática; 🔴 si está rota.
└── NO ↓

¿La desviación es solo de nombre?
├── SÍ → ¿El nombre es el idiomático del lenguaje?
│       ├── SÍ → 🟢 Aceptable sin marcar.
│       └── NO → 🟡 Aceptable con documentación.
└── NO → Revisar manualmente.
```

## 📂 Dónde vive cada desviación / Where each deviation lives

**ES:** La adaptación concreta se declara en el README de Nivel 3 del módulo, tanto durante el sprint como en revisiones posteriores. En el ciclo de auditoría, el registro del pase conserva la decisión del autor y las comprobaciones. Las fichas opcionales de lenguaje explican causas compartidas, sin duplicar esas declaraciones ni convertirse en un requisito para aceptar una adaptación.

**EN:** Declare concrete adaptations in the module's Level 3 README during both sprints and later reviews. In the audit cycle, the pass record retains author decisions and checks. Optional language records explain shared causes without duplicating those declarations or becoming a prerequisite for accepting an adaptation.

| Lugar / Place | Qué contiene / What it holds | Cuándo se actualiza / Updated when |
|---|---|---|
| README de módulo / Module README | Adaptación concreta, justificación, impacto y evidencia / Concrete adaptation, rationale, impact, and evidence | Al implementar o revisar / When implementing or reviewing |
| [`idioms/{lang}.md`](idioms/) | Particularidades adicionales y enlaces a decisiones, si aporta contenido / Additional specifics and decision links where useful | A demanda / On demand |
| `data/idiomaticity_state.tsv` | Fidelidad, eje bloqueante, desviaciones documentadas, fecha y commit / Fidelity, blocking axis, documented deviations, date, and commit | Con evidencia nueva / With new evidence |
| `docs/audits/{NN}_Audited_{Modulo}.md` | Decisiones del autor y verificaciones: fecha, alcance, comando y resultado / Author decisions and checks: date, scope, command, and result | En cada pase / Each pass |
| Commit de código / Code commit | La implementación real | Al implementar / When implementing |

**ES:** Cada documento tiene autoridad por aspecto, no por duplicación. Si el módulo no existe, la excepción se documenta en la auditoría, sin inventar un README. Las decisiones históricas que enlazan fichas existentes se conservan. **No hay changelog aparte**: el registro, la fila del estado y Git conservan el historial.

**EN:** Each document has authority by aspect, not duplication. If a module does not exist, document the exception in the audit without inventing a README. Preserve historical decisions linked by existing records. **There is no separate changelog**: the record, state row, and Git retain history.

## 🔍 Validación / Validation

**ES:** Es un procedimiento de revisión, no una afirmación de tooling ya
implementado. Comprueba el README con `README_Template.md`, y la clasificación
del pase con los ejes de `IDIOMATICITY_LEVELS.md`. No derives fidelidad solo
del número de desviaciones ni de una ficha opcional.

**EN:** This is a review procedure, not a claim that tooling is implemented.
Check the README against `README_Template.md`, and audit classification against
the axes of `IDIOMATICITY_LEVELS.md`. Do not derive fidelity solely from
deviation counts or an optional record.

```pseudocode
for each audited (language, module)
    read module README if the module exists
    read audit decisions and evidence for this pair
    check declared adaptations, rationale, impact, and evidence
    check module_fidelity and blocking_axis against the audit's axis evaluation
    check deviations_documented against this pair's documented audit findings
    check commit and last_updated against the verification record
    if a language record exists
        check its links and scope; do not require it otherwise
```

**ES:** Una fila antigua no acredita el runtime actual ni la alineación con
una plantilla posterior. Conserva fecha y commit hasta una nueva comprobación.

**EN:** An old row does not certify the current runtime or alignment with
a later template. Preserve its date and commit until a new check.
🚫 Anti-ejemplos / Anti-examples

ES: Cómo NO documentar una desviación.

EN: How NOT to document a deviation.
Anti-ejemplo 1 — Sin motivo / Without reason
markdown

### D1 — No usamos size

**Desviación:** usamos `len` en vez de `size`.

**Motivo:** porque sí.

ES: El motivo debe referenciar una característica del lenguaje o de la comunidad, no una preferencia.

EN: The reason must reference a language or community characteristic, not a preference.
Anti-ejemplo 2 — Sin evidencia / Without evidence
markdown

### D2 — Diferente indicador de fallo

**Desviación:** usamos `-1`.

**Motivo:** funciona.

ES: Falta: categoría, severidad, estado, evidencia y justificación frente al contrato y la fase. El lenguaje por sí solo no determina la severidad de `-1`.

EN: Missing: category, severity, state, evidence and justification against contract and phase. The language alone does not determine the severity of `-1`.
Anti-ejemplo 3 — Dos desviaciones mezcladas / Two deviations merged
markdown

### D3 — Cambiamos nombres y agregamos deinit

**Desviación:** usamos `new` en vez de `init` y añadimos `deinit` para liberar memoria.

ES: Cada desviación va en su propia entrada. La de construcción (C3) y la de API adicional (que no es desviación, es extensión) deben separarse.

EN: Each deviation goes in its own entry. The construction one (C3) and the API addition (not a deviation, an extension) must be separated.
Anti-ejemplo 4 — Desviación no listada en la tabla de estados / Deviation not listed in the state table

**ES:** Si las desviaciones verificadas de un par `(lenguaje, módulo)` no coinciden con su fila de estado, la revisión debe reportarlo. No se compara el total de una ficha de lenguaje con cada módulo.

**EN:** If verified deviations for a `(language, module)` pair do not match its state row, report the mismatch during review. Do not compare a language record's total against each module.
📋 Criterios de aceptación del propio documento

    □

    Las 6 categorías están definidas con ejemplos legítimos y no legítimos.
    □

    Los 4 niveles de severidad están definidos con impacto concreto.
    □

    El árbol de decisión cubre todos los casos.
    □

    La plantilla es completa y usable.
    □

    Hay al menos 1 ejemplo completo y 4 anti-ejemplos.
    □

    Los lugares y la autoridad por aspecto están especificados.
    □

    Los scripts de validación local y cruzada están en pseudocódigo.
    □

    El documento no repite el PSEUDOCODE_CONVENTION.md — solo lo extiende.

🔗 Referencias / References

    docs/PSEUDOCODE_CONVENTION.md — El contrato del pseudocódigo (define qué se desvía).

    docs/IDIOMATICITY_LEVELS.md — La escala de 4 niveles (define cuánto baja).

    docs/LANGUAGE_CHARACTERISTICS.md — Los 11 ejes (define por qué se desvía).

    docs/PARADIGM_FAMILIES.md — La agrupación de los 50 lenguajes.

    data/canonical_names.tsv — La tabla de traducción.

    data/language_characteristics.tsv — La clasificación máquina-legible.

    data/idiomaticity_state.tsv — El estado actual por (lenguaje, módulo).

Última actualización / Last update: 2026-11-02