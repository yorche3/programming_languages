---
layout: default
title: Auditoría 08 — Efficient Sort
nav_exclude: true
---

# Auditoría de Módulo: 08_Efficient_Sort
# Module Audit: 08_Efficient_Sort

Registro del pase de auditoría del módulo `08_Efficient_Sort`, homologado en el
roadmap a `50/50`.
/ Record of the audit pass of module `08_Efficient_Sort`, homologated in the
roadmap at `50/50`.

- **Especificación vigente / Current specification:** [`08_Efficient_Sort.md`](../core/algorithms/08_Efficient_Sort.md)
- **Guía de implementación / Implementation guide:** [`08_Efficient_Sort.md`](../implementations/08_Efficient_Sort.md)
- **Encargo / Request:** [`audit.prompt.md`](audit.prompt.md)
- **Convención / Convention:** [`README.md`](README.md)
- **Escala / Scale:** [`IDIOMATICITY_LEVELS.md`](../ruleset/IDIOMATICITY_LEVELS.md)
- **Severidad / Severity:** [`DEVIATION_POLICY.md`](../ruleset/DEVIATION_POLICY.md)
- **Estado / Status:** **en preparación** — rama `audit/algorithms/efficient-sort` creada desde `docs/repo/core-documentation-template`; inventario de los 50 submódulos hecho; barrido léxico pendiente / **in preparation** — branch created from the docs branch; 50-submodule inventory done; lexical sweep pending
- **Última verificación / Last verification:** —

---

## Criterios de Evaluación / Evaluation Criteria

**ES:** El pase comprueba dos capas: la **capa del módulo** —los criterios de
aceptación de la especificación y el techo de complejidad declarados en
[`README.md`](README.md#-alcance-por-módulo--scope-per-module) para
`08 efficient_sort`— y la **capa del lenguaje** —los nueve ejes de
[`IDIOMATICITY_LEVELS.md`](../ruleset/IDIOMATICITY_LEVELS.md) con la severidad de
[`DEVIATION_POLICY.md`](../ruleset/DEVIATION_POLICY.md)—. Nada se audita contra
reglas que no estén en una de las dos capas.

**EN:** The pass checks two layers: the **module layer** —the specification's
acceptance criteria and the complexity ceiling declared in
[`README.md`](README.md#-alcance-por-módulo--scope-per-module) for
`08 efficient_sort`— and the **language layer** —the nine axes of
[`IDIOMATICITY_LEVELS.md`](../ruleset/IDIOMATICITY_LEVELS.md) with
[`DEVIATION_POLICY.md`](../ruleset/DEVIATION_POLICY.md)'s severity—. Nothing is
audited against rules outside those two layers.

### Capa del módulo / Module layer

**ES:** Según la especificación vigente: los cuatro algoritmos implementados a
mano —quick (Hoare, pivote central, recursión sobre la partición menor), merge
(fusión manual estable), heap (max-heap plano con `sift_down` explícito) y
rojo-negro LLRB 2-3 con nodo propio (`key`, `count`, `color`, `left`, `right`),
contadores de duplicados e in-order—, sin rutinas de ordenamiento **ni de
selección** de la biblioteca; `absent` sin excepciones, distinto de una secuencia
vacía presente y sin códigos numéricos ni booleanos de éxito; quick y heap
**in-place** devolviendo la misma secuencia, merge y rojo-negro con contenedor
nuevo y entrada preservada; helpers de paso e inspección mínimos (Vía A o Vía B)
para verificar invariantes de heap tras construir y tras cada extracción y de
árbol tras cada inserción completa; `src/` separado de `test/`; y README de
Nivel 3 conforme a la plantilla, con su ejemplo razonado y las adaptaciones
declaradas.

**EN:** Per the current specification: the four algorithms written by hand —
quick (Hoare, middle pivot, recursion on the smaller partition), merge (stable
manual merge), heap (flat max-heap with explicit `sift_down`), and red-black
LLRB 2-3 with its own node (`key`, `count`, `color`, `left`, `right`), duplicate
counts, and in-order emission—, with no library sorting **or selection**
routines; `absent` without exceptions, distinct from a present empty sequence,
and no numeric or boolean success codes; quick and heap **in-place** returning
the same sequence, merge and red-black with a new container and input preserved;
minimal step and inspection helpers (Path A or Path B) to verify heap invariants
after building and after each extraction, and tree invariants after every
completed insertion; `src/` separated from `test/`; and a Level 3 README matching
the template, with its worked example and declared adaptations.

### Comprobaciones / Checks

| # | Comprobación / Check | Evidencia / Evidence |
|---|---|---|
| 1 | Cuatro algoritmos manuales y duplicados conservados / Four manual algorithms and duplicates preserved | Sin ordenamiento ni selección de biblioteca en las fuentes rastreadas; multiplicidad verificada por la suite / No library sort or selection in tracked sources; multiplicity checked by the suite |
| 2 | `Node` propio y su representación documentada / Own `Node` and documented representation | `key`, `count`, `color`, hijos; README lo explica sin suponer nodos de biblioteca / `key`, `count`, `color`, children; README explains it without assuming library nodes |
| 3 | Heap plano y `sift_down` explícito / Flat heap and explicit `sift_down` | Montículo sobre la secuencia, hijos `2i + 1`/`2i + 2`, sin degradar a `O(n² log n)` / Heap over the sequence, children `2i + 1`/`2i + 2`, not degraded to `O(n² log n)` |
| 4 | Rojo-negro LLRB con contadores e in-order / Red-black LLRB with counts and in-order | Reglas LLRB sin mezclar variantes; helpers de invariantes Vía A/B usados por `test/` / LLRB rules without mixing variants; Path A/B invariant helpers used by `test/` |
| 5 | Ausencia distinta de vacío / Absence distinct from empty | `absent` → `absent`, `[]` → secuencia vacía presente; sin códigos de éxito / `absent` → `absent`, `[]` → present empty sequence; no success codes |
| 6 | Propiedad y captura de datos / Ownership and input capture | quick/heap in-place con la misma secuencia; merge/rojo-negro con contenedor nuevo y entrada intacta / quick/heap in-place with the same sequence; merge/red-black with a new container and untouched input |
| 7 | Complejidad frente al techo / Complexity against the ceiling | Quick `O(n log n)` promedio y `O(n²)` peor; merge `O(n log n)` + `O(n)`; heap `O(n log n)` + `O(1)`; rojo-negro `O(n log(d + 1))` + `O(d)` nodos + `O(n)` emisión / quick average and worst; merge; heap; red-black |
| 8 | Suites en verde y README N3 / Suites green and N3 README | Comando nativo de `glot/data/languages.tsv` por lenguaje, con salida real; README del módulo contra la plantilla y su acta de evidencia / Native command from `glot/data/languages.tsv` per language, with real output; module README against the template and its evidence record |
| 9 | Nueve ejes de idiomaticidad / Nine idiomaticity axes | `construction`, `naming`, `failure`, `access`, `encapsulation`, `unsafe`, `complexity`, `documentation`, `tests`; nivel = mínimo de los aplicables / level = minimum over applicable axes |

## Alcance y método de esta verificación / Scope and method

| Paso / Step | Alcance / Scope | Resultado / Result |
|---|---|---|
| 1. Barrido léxico / Lexical scan | Fuentes rastreadas del módulo en los 50 submódulos, sin suites ni artefactos / Tracked module sources in the 50 submodules, excluding suites and artifacts | ⏳ pendiente / pending |
| 2. Lectura / Code review | Las coincidencias del paso 1 más constructor, nombres, indicador de fallo, acceso, encapsulación y complejidad / Step 1's hits plus constructor, names, failure indicator, access, encapsulation and complexity | ⏳ pendiente / pending |
| 3. Suites / Test suites | `glot test {lang} algorithms/efficient_sort` en los 50 / in all 50 | ⏳ pendiente / pending |
| 4. Documentación / Documentation | README N3 del módulo en cada submódulo / N3 module README in each submodule | ⏳ pendiente / pending |
| 5. Árboles / Worktrees | `git -C {lang} status --short` en los 50 / in all 50 | ⏳ pendiente / pending |

**ES:** El barrido usa **solo archivos rastreados por `git ls-files`**, que es lo
que descarta `target/`, `node_modules/`, `.build/`, `zig-out/`, `dist/` y el resto
de artefactos. Ninguna salida de este registro se inventará: el detalle por
comando irá en el registro de verificaciones.

**EN:** The sweep uses **only files tracked by `git ls-files`**, which filters
out `target/`, `node_modules/`, `.build/`, `zig-out/`, `dist/` and the remaining
artifacts. No output in this record will be invented: the per-command detail goes
into the verification log.

## Estado por Lenguaje / Status by Language

⏳ Pendiente del barrido / Pending the sweep.

## Deuda por lenguaje / Debt per language

⏳ Pendiente del barrido / Pending the sweep.

## Plan de cierre / Closure plan

⏳ Pendiente del barrido / Pending the sweep.

## Registro de verificaciones / Verification log

| Fecha / Date | Alcance / Scope | Comando o fuente / Command or source | Resultado / Result |
|---|---|---|---|
| 2026-12-18 | Requisito de apertura / Opening requirement | `grep` de `docs/ROADMAP.md` | `core.algorithms.efficient_sort ✅ 50/50` con los 50 lenguajes listados / with all 50 languages listed |
| 2026-12-18 | Inventario por lenguaje / Per-language inventory | `git -C {lang} ls-files core/algorithms/efficient_sort`, `test -f …/README.md`, `git -C {lang} status --short`, `git -C {lang} branch --show-current` | 50/50 con módulo y README presentes, rama `main` y árbol limpio; entre 4 y 17 archivos rastreados por lenguaje / 50/50 with module and README present, `main` branch and clean tree; 4–17 tracked files per language |
