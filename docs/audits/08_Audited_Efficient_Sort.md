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
- **Estado / Status:** **cerrado / closed (2026-12-18)** — 50/50 suites en verde, 50/50 lenguajes en 🟢, ningún hallazgo que abra `align` y 25 commits de comentarios integrados en el `main` de su submódulo; cierre anotado en `docs/ROADMAP.md` y en `docs/ROADMAP_UPDATE_CHECKLIST.md` / 50/50 suites green, 50/50 languages at 🟢, no finding that opens an `align` and 25 comment commits merged into each submodule's `main`; the closure is noted in `docs/ROADMAP.md` and `docs/ROADMAP_UPDATE_CHECKLIST.md`
- **Última verificación / Last verification:** 2026-12-18 — `glot test {lang} algorithms/efficient_sort` en los 50 (50/50 en verde) y re-ejecución de las 25 suites tras las correcciones de comentarios (25/25 en verde) / in all 50 (50/50 green) and re-run of the 25 suites after the comment fixes (25/25 green)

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
| 1. Barrido léxico / Lexical scan | Fuentes rastreadas del módulo en los 50 submódulos, sin suites ni artefactos / Tracked module sources in the 50 submodules, excluding suites and artifacts | ✅ **87 fuentes en 50 lenguajes** / 87 sources in 50 languages: `sort` 25 coincidencias en 10 lenguajes, `select` 2 en 2, `option` 256 en 10, `exc` 4 en 1, `unsafe` 0, `doc` 586 en 22 |
| 2. Lectura / Code review | Las coincidencias del paso 1 más constructor, nombres, indicador de fallo, acceso, encapsulación y complejidad / Step 1's hits plus constructor, names, failure indicator, access, encapsulation and complexity | ✅ Sin ordenamiento ni selección de biblioteca en los 50; `forth` con `allocate throw`; ausencia nativa declarada en los 10 lenguajes con `Option`/`Maybe`/`None`; ningún heap indexado por recorrido; coste declarado en los 50 / No library sort or selection in the 50; cost declared in the 50 |
| 3. Suites / Test suites | `glot test {lang} algorithms/efficient_sort` en los 50 / in all 50 | ✅ **50/50 en verde** / 50/50 green — 48 en la primera pasada y `groovy`/`kotlin` repetidos (agotaron el límite de 900 s del bucle) / 48 first pass, `groovy`/`kotlin` re-run |
| 4. Documentación / Documentation | README N3 del módulo en cada submódulo / N3 module README in each submodule | ✅ 50/50 con las **13 secciones** de la plantilla, la combinación aplicada y las adaptaciones declaradas; 35 citan el acta de evidencia / 50/50 with the template's 13 sections; 35 cite the evidence record |
| 5. Árboles / Worktrees | `git -C {lang} status --short` en los 50 / in all 50 | ✅ 50/50 limpios, antes y después de las suites / 50/50 clean, before and after the suites |

**ES:** El barrido usa **solo archivos rastreados por `git ls-files`**, que es lo
que descarta `target/`, `node_modules/`, `.build/`, `zig-out/`, `dist/` y el resto
de artefactos. Ninguna salida de este registro se ha inventado: el detalle por
comando está en el registro de verificaciones.

**EN:** The sweep uses **only files tracked by `git ls-files`**, which filters
out `target/`, `node_modules/`, `.build/`, `zig-out/`, `dist/` and the remaining
artifacts. No output in this record is invented: the per-command detail is in the
verification log.

**ES:** Una salvedad de método: el filtro de extensiones del barrido no incluye
`.clj`, así que la fuente de `clojure`
(`src/efficient_sort/efficient_sort.clj`) se barrió a mano con los mismos seis
patrones; no apareció nada. Se anota para que el siguiente barrido añada la
extensión.

**EN:** One method caveat: the sweep's extension filter does not include `.clj`,
so `clojure`'s source (`src/efficient_sort/efficient_sort.clj`) was swept by hand
with the same six patterns; nothing came up. Recorded so the next sweep adds the
extension.

## Criterio de complejidad / Complexity criterion

**ES:** La tabla de «Algoritmos esperados» de la especificación declara las
cotas **de referencia**, y la sección de representación autoriza, «en V2/V4, o
con acceso indexado costoso», declarar «las conversiones, copias, estructura
persistente y coste real, incluida cualquier diferencia respecto de las cotas de
referencia»; la única degradación prohibida es llevar el heap a una lista
enlazada indexada por recorrido (`O(n² log n)`). Con ese marco, el veredicto del
barrido es:

1. El `O(n²)` peor caso de quick **no es desviación**: lo impone la propia
   especificación al fijar el pivote central determinista.
2. Una diferencia de coste **impuesta por el almacenamiento del lenguaje** —array
   persistente con actualización `O(log n)` en BEAM, Elm y Gleam, copia `O(n)`
   al devolver una secuencia nueva en V2/V4, pila `O(n)` sin TCO garantizado—
   queda autorizada por la especificación al declararse en el README, y los 50
   la declaran en `Limitaciones conocidas`.
3. **Ningún lenguaje degrada el heap** a lista enlazada indexada por recorrido:
   donde el acceso es persistente se usa array o mapa indexado (`:array`,
   `Array`, `Dict`, vector persistente) y donde hay array mutable (`STArray`,
   `Array`, `int array`, `simple-vector`) el acceso es `O(1)`.
4. La ausencia de TCO de la plataforma **no cambia las cotas**: el pseudocódigo
   canónico de quick solo anida una llamada por nivel, así que la pila sigue
   siendo `O(log n)` aunque el lenguaje no elimine llamadas finales.

**EN:** The specification's “Expected algorithms” table declares the bounds as
**reference** bounds, and its representation section authorizes, “for V2/V4 or
costly indexed access”, declaring “conversions, copies, persistence, and actual
costs, including differences from reference bounds”; the only prohibited
degradation is turning the heap into a traversal-indexed linked list
(`O(n² log n)`). Under that frame the sweep's verdict is: quick's `O(n²)` worst
case is not a deviation (the specification imposes the deterministic middle
pivot); a cost difference **forced by the language's storage** is authorized
once declared in the README, and all 50 declare it; **no language degrades the
heap**; and the platform's missing TCO does not move the bounds, because the
canonical pseudocode nests a single call per level.

## Estado por Lenguaje / Status by Language

### 🔴 Requieren Refactorización (Fallo) / Require Refactoring (Fail)

- — Ninguno: las 50 suites nativas están en verde y el barrido no encontró
  ordenamiento ni selección de biblioteca, excepciones en el camino de contrato
  ni mecanismos peligrosos / None: all 50 native suites are green and the sweep
  found no library sort or selection, no exceptions on the contract path and no
  dangerous mechanisms.

### 🟡 Advertencias / Warnings

- — Ninguna abierta / None open. Las dos observaciones de forma (etiquetas
  documentales en `javascript`, `lua` y `php`; diferencias de coste declaradas)
  quedan resueltas como criterio del autor más abajo, en *Criterios del autor*,
  y **no se marcan como fallo ni desviación** / Both form observations
  (documentation tags in `javascript`, `lua` and `php`; declared cost
  differences) are settled as the author's criteria below, under *Author's
  criteria*, and are **not marked as a failure or deviation**.

### 🔵 Aceptados por el autor / Accepted by the author

- — Ninguno: no hay desviación pendiente de aceptación por escrito / None: no
  deviation awaits written acceptance.

### 🟢 Homologados / Homologated

- **50 lenguajes / languages**: `ada`, `assembly`, `ballerina`, `c`, `clojure`,
  `cobol`, `common-lisp`, `cpp`, `crystal`, `csharp`, `d`, `dart`, `elixir`,
  `elm`, `erlang`, `forth`, `fsharp`, `gleam`, `go`, `grain`, `groovy`,
  `haskell`, `haxe`, `java`, `javascript`, `julia`, `kotlin`, `lua`, `nim`,
  `ocaml`, `perl`, `php`, `prolog`, `purescript`, `python`, `r`, `racket`,
  `raku`, `rescript`, `rexx`, `ruby`, `rust`, `scala`, `scheme`, `swift`,
  `tcl-tk`, `typescript`, `v`, `vala`, `zig`

**ES:** 🟢 significa que los cuatro algoritmos son manuales —sin ordenamiento ni
selección de biblioteca—, que el `Node` del LLRB es propio con `key`, `count`,
`color` e hijos, que el heap es plano con `sift_down` explícito sin degradarse a
`O(n² log n)`, que `absent` es distinto de la secuencia vacía presente y sin
códigos de éxito, que quick y heap ordenan sobre la misma secuencia mientras
merge y rojo-negro devuelven contenedor nuevo preservando la entrada, que hay
superficie de inspección (Vía A o Vía B) para las invariantes, que el README N3
es conforme a la plantilla y que la suite nativa está en verde.

**EN:** 🟢 means the four algorithms are hand-written —no library sort or
selection—, the LLRB `Node` is the module's own with `key`, `count`, `color` and
children, the heap is flat with an explicit `sift_down` and is not degraded to
`O(n² log n)`, `absent` is distinct from the present empty sequence with no
success codes, quick and heap sort on the same sequence while merge and
red-black return a new container preserving the input, the inspection surface
(Path A or Path B) exists for the invariants, the N3 README matches the template
and the native suite is green.

### Diferencias de coste declaradas / Declared cost differences

**ES:** Todas están en `Limitaciones conocidas` del README del módulo y las
autoriza la especificación (ver *Criterio de complejidad*); no son deuda.

**EN:** All of them sit in the module README's `Limitaciones conocidas` and are
authorized by the specification (see *Complexity criterion*); none is debt.

| Lenguaje / Language | Diferencia declarada / Declared difference | Veredicto / Verdict |
|---|---|---|
| `clojure` | Espacio auxiliar `O(n)` en quick y heap; recursión de pila sin optimizar en merge y quick / `O(n)` auxiliary space in quick and heap; unoptimised stack recursion in merge and quick | 🟢 V2 |
| `common-lisp` | Recursión no final en merge, árbol y quick (quick sí itera la partición mayor) / Non-tail recursion in merge, tree and quick (quick iterates the larger partition) | 🟢 |
| `elixir` | `heap_sort/1` cuesta `O(n log² n)` (`:array` con actualización `O(log n)` y conversión `O(n)` por llamada); quick, merge y árbol sin TCO / `O(n log² n)` heap; no TCO in quick, merge and tree | 🟢 V2 |
| `elm` | `heapSort` sobre `Array` persistente; `quickSort` no itera la partición mayor; `merge` y `emit` no son de cola / persistent-array heap; quick does not iterate; merge and emit not tail | 🟢 V2 |
| `erlang` | `heap_sort/1` cuesta `O(n log² n)`; quick, merge y `rb_to_sequence/1` no son de cola / `O(n log² n)` heap; quick, merge and `rb_to_sequence/1` not tail | 🟢 V2 |
| `forth` | `allocate throw` en las cuatro reservas; Gforth no garantiza TCO / `allocate throw` on the four allocations; no TCO guarantee | 🟢 |
| `fsharp` | `siftDown` recursivo (pila `O(log n)`); mergesort y árbol no in-place / recursive `siftDown`; merge and tree not in place | 🟢 V2 |
| `gleam` | Heap sobre mapa persistente `O(log32 n)` por acceso; quick sin buffer mutable y recursivo no de cola / `O(log32 n)` access heap; quick without a mutable buffer, not tail | 🟢 V2 |
| `grain` | Heap recursivo con `O(log n)` de pila y conversión lista↔array `O(n)` por llamada; quick sin la pila `O(log n)` / recursive heap with `O(log n)` stack; quick without the `O(log n)` stack | 🟢 V2 |
| `haskell` | Pila `O(n)` en `quickSort` y `mergeSort`; el heap usa `STArray` local (`O(n)` de `thaw`) / `O(n)` stack in quick and merge; heap on a local `STArray` | 🟢 V2 |
| `ocaml` | `quick_sort` con pila `O(n)`; copia `O(n)` en quick y heap al devolver lista nueva; árbol con `O(d)` nodos y `O(n log(d + 1))` de asignación / `O(n)` stack in quick; `O(n)` copies; `O(d)` nodes and `O(n log(d + 1))` allocation | 🟢 V2 |
| `prolog` | Quick con pila `O(n)`; `merge_lists/3` no de cola; conversión lista↔`v/N` en los bordes del heap / `O(n)` quick stack; non-tail merge; list↔`v/N` conversion at the heap edges | 🟢 V4 |
| `purescript` | `Array Int` inmutable: `heapSort` hace un `thaw` de `O(n)` una vez y los helpers de `siftDown` copian por llamada / `heapSort` thaws once; the `siftDown` helpers copy per call | 🟢 V2 |
| `racket` | Quick recursa sobre ambas particiones: pila `O(n)` en el peor caso / Quick recurses on both partitions: `O(n)` stack in the worst case | 🟢 V2 |
| `r` | Merge sort con `O(n log n)` de asignación acumulada / Merge sort with `O(n log n)` cumulative allocation | 🟢 |
| `scheme` | Copia `O(n)` en quick y heap / `O(n)` copy in quick and heap | 🟢 V2 |
| `scala` | `llrbInsert` y `appendInOrder` recursivos; `null` como indicador de ausencia / recursive `llrbInsert` and `appendInOrder`; `null` as absence | 🟢 |
| `v` | Las rotaciones del LLRB reconstruyen dos nodos por rotación / LLRB rotations rebuild two nodes per rotation | 🟢 |
| `javascript`, `lua`, `php` | Comentarios con etiquetas de generador formal (`@param`/`@returns`) / comments carry formal generator tags | 🟢 ver *Criterios del autor* / see *Author's criteria* |
| los 50 / all 50 | Pivote central determinista (`O(n²)` peor en quick) y ausencia de TCO de la plataforma donde la hay / deterministic middle pivot and platform-level missing TCO where applicable | 🟢 impuesto por la especificación / imposed by the specification |

## Deuda por lenguaje / Debt per language

**ES:** No hay deuda abierta: ningún 🔴, ningún 🟠 y ningún 🟡. El pase **no
abre `align`**.

**EN:** No open debt: no 🔴, no 🟠 and no 🟡. The pass **opens no `align`**.

| Lenguaje / Language | Hallazgo / Finding | Ruta / Route |
|---|---|---|
| — | Ninguno / None | Sin `align` / No `align` |

### Criterios del autor / Author's criteria

**ES:** Resueltos el 2026-12-18. El autor confirma que **aún no se hace
documentación de código formal**: las etiquetas de generador que haya en las
fuentes son justamente lo que se va a corregir o actualizar, y ese trabajo **no
entra en rama `align`**: se hace directamente sobre el `main` de cada submódulo.
Criterios fijados:

1. **Sin documentación de código formal** en este pase: la documentación del
   módulo es el README N3. Las etiquetas de generador (`@param`, `@returns`,
   `/**`, `///`, `-- |`, `//!`…) se retiran o se convierten en comentarios
   breves.
2. **Comentarios breves**: solo cuando aporten algo nuevo o una característica o
   restricción que la documentación no fije; no se repite en el código lo que ya
   dice el README.
3. **`assembly` y `forth`**: por lo intrincado de su sintaxis, **sí se comenta
   la secuencia de pasos** —qué hace cada tramo y en qué orden— y, cuando se
   considere adecuado, un breve porqué, contrastado con las buenas prácticas de
   esos lenguajes.
4. **Se registra, no es desviación**: el criterio queda anotado aquí y **no** se
   marca como fallo ni desviación; los lenguajes siguen en 🟢 y
   `deviations_documented` sigue en `0`.
5. **Commit**: las correcciones de comentarios van en un commit por submódulo
   sobre su `main`, sin rama `align`.
6. **Diferencias de coste declaradas**: aceptadas como 🟢 (la especificación las
   autoriza al declararlas y los 50 README lo hacen); no se abren fichas.

**EN:** Resolved on 2026-12-18. The author confirms that **formal code
documentation is not in place yet**: the generator tags in the sources are
precisely what will be corrected or updated, and that work **does not go into an
`align` branch**: it goes directly on each submodule's `main`. Criteria set:
(1) no formal code documentation in this pass —the N3 README is the module's
documentation—, so generator tags are removed or turned into brief comments;
(2) comments stay brief, only when they add something new or a characteristic or
restriction the documentation does not fix, never repeating the README;
(3) in `assembly` and `forth`, given their intricate syntax, the **sequence of
steps is commented** —what each stretch does and in what order— with a short
why where appropriate, checked against those languages' good practices;
(4) the criterion is recorded here and is **not** marked as a failure or
deviation, so the languages stay 🟢 and `deviations_documented` stays `0`;
(5) the comment fixes go in one commit per submodule on its `main`, with no
`align` branch; (6) the declared cost differences are accepted as 🟢 and no
records are opened.

### Correcciones de comentarios / Comment fixes

**ES:** Aplicadas tras registrar los criterios, en el `main` de cada submódulo y
con un commit por lenguaje (sin rama `align`). No cambian comportamiento: la
suite de cada submódulo se ejecutó después del cambio y sigue en verde. En los
lenguajes con documentación formal se retiró la marca de generador y se
recortaron las cabeceras que repetían el README; en `assembly` y `forth` se
añadieron las listas de pasos y los porqués. Lenguajes sin cambio: los que no
tenían documentación formal (`ada`, `ballerina`, `c`, `clojure`, `cobol`,
`common-lisp`, `cpp`, `crystal`, `go`, `grain`, `julia`, `nim`, `perl`, `prolog`,
`python`, `r`, `racket`, `raku`, `rescript`, `rexx`, `ruby`, `scheme`, `tcl-tk`,
`v`, `vala`).

**EN:** Applied after recording the criteria, on each submodule's `main` with one
commit per language (no `align` branch). Behaviour does not change: every
submodule's suite ran after the change and is still green. Languages with formal
documentation lost the generator marker and the headers that repeated the README;
`assembly` and `forth` gained the step lists and the why notes. Unchanged: the
languages that had no formal documentation (`ada`, `ballerina`, `c`, `clojure`,
`cobol`, `common-lisp`, `cpp`, `crystal`, `go`, `grain`, `julia`, `nim`, `perl`,
`prolog`, `python`, `r`, `racket`, `raku`, `rescript`, `rexx`, `ruby`, `scheme`,
`tcl-tk`, `v`, `vala`).

| Lenguaje / Language | Commit en `main` / Commit on `main` |
|---|---|
| `assembly` | `ee4f7f3` |
| `csharp` | `a2fc69d` |
| `d` | `75b86fe` |
| `dart` | `7db2ab6` |
| `elixir` | `04b0871` |
| `elm` | `666f3f1` |
| `erlang` | `7ad8909` |
| `forth` | `329e677` |
| `fsharp` | `49d9571` |
| `gleam` | `7f1a056` |
| `groovy` | `c47cd72` |
| `haskell` | `ddf4ec5` |
| `haxe` | `13d71ec` |
| `java` | `07f4873` |
| `javascript` | `b5e37ff` |
| `kotlin` | `3932407` |
| `lua` | `d1a4ed6` |
| `ocaml` | `dda864e` |
| `php` | `817bfb0` |
| `purescript` | `f4176ce` |
| `rust` | `8acf750` |
| `scala` | `0db2185` |
| `swift` | `423673b` |
| `typescript` | `314aa5a` |
| `zig` | `800d222` |

## Plan de cierre / Closure plan

**ES:** **Cerrado el 2026-12-18.** El barrido no abrió ningún `align`: los 50
lenguajes quedaron en 🟢, las 25 correcciones de comentarios se hicieron en un
commit por submódulo sobre su `main` (ver *Correcciones de comentarios*) y las 25
suites se re-ejecutaron en verde. El cierre se anotó en
[`ROADMAP_UPDATE_CHECKLIST.md`](../ROADMAP_UPDATE_CHECKLIST.md) y en la fila del
módulo de `docs/ROADMAP.md` (la fila pasa a ✅ con la nota del cierre y el
encabezado de la Fase 1 pasa a `implementados: 4/50`; el contador del sprint no se
toca). La fila del índice de [`README.md`](README.md) queda con los contadores del
pase. Ver [`AUDIT_WORKFLOW.md`](../AUDIT_WORKFLOW.md).

**EN:** **Closed on 2026-12-18.** The sweep opened no `align`: the 50 languages
sit at 🟢, the 25 comment fixes landed in one commit per submodule on its `main`
(see *Comment fixes*) and the 25 suites were re-run green. The closure is noted in
`ROADMAP_UPDATE_CHECKLIST.md` and in the module's row in `docs/ROADMAP.md` (the row
becomes ✅ with the closure note and the Phase 1 header becomes
`implementados: 4/50`; the sprint counter is untouched). The index row in
`README.md` carries the pass counts. See `AUDIT_WORKFLOW.md`.

## Registro de verificaciones / Verification log

| Fecha / Date | Alcance / Scope | Comando o fuente / Command or source | Resultado / Result |
|---|---|---|---|
| 2026-12-18 | Requisito de apertura / Opening requirement | `grep` de `docs/ROADMAP.md` | `core.algorithms.efficient_sort ✅ 50/50` con los 50 lenguajes listados / with all 50 languages listed |
| 2026-12-18 | Inventario por lenguaje / Per-language inventory | `git -C {lang} ls-files core/algorithms/efficient_sort`, `test -f …/README.md`, `git -C {lang} status --short`, `git -C {lang} branch --show-current` | 50/50 con módulo y README presentes, rama `main` y árbol limpio; entre 4 y 17 archivos rastreados por lenguaje / 50/50 with module and README present, `main` branch and clean tree; 4–17 tracked files per language |
| 2026-12-18 | Barrido léxico / Lexical sweep (50) | `git -C {lang} ls-files "core/algorithms/efficient_sort"` filtrado por extensiones y sin suites, más `grep` de los patrones de cada eje (`/tmp/audit_sweep.sh`) y barrido manual de `clojure` | 87 fuentes en 50 lenguajes / 87 sources in 50 languages. `sort` 25 en 10 lenguajes (comentarios y nombres propios: `quick_sort!`, `merge-sorted`, `merge_sorted`…); `select` 2 en 2 (comentarios de `cpp` y `swift`); `option` 256 en 10; `exc` 4 en 1; `unsafe` 0; `doc` 586 en 22 |
| 2026-12-18 | Sin ordenamiento ni selección de biblioteca / No library sort or selection (50) | `grep` ampliado de `sort`, `sorted`, `qsort`, `lsort`, `lists:sort`, `Arrays.sort`, `std::sort`, `table.sort`, `algorithm.sort`, `min`/`max`, `minBy`, `minimum`… sobre las 87 fuentes | Sin llamadas de biblioteca en el camino caliente / No library calls on the hot path; todas las coincidencias son comentarios o nombres del propio módulo / every hit is a comment or the module's own name |
| 2026-12-18 | Ausencia nativa / Native absence (50) | Lectura de fuentes y README de los 10 lenguajes con coincidencias de `option` (`elm`, `fsharp`, `gleam`, `grain`, `haskell`, `ocaml`, `purescript`, `python`, `rescript`, `rust`) | Los 10 declaran en el README que `Option`/`Maybe`/`None`/`option<…>`/`Maybe` es la ausencia, distinta de la secuencia vacía presente / all 10 declare the absent representation in the README |
| 2026-12-18 | Acceso indexado del heap / Heap indexed access (50) | `grep` de `list-ref`, `List.nth`, `nth`, `!!`, `elemAt`, `Enum.at`, `elt`… en las 87 fuentes | Ningún heap indexado por recorrido (`O(n² log n)`); donde el acceso es persistente se usa array o mapa indexado, y donde hay array mutable el acceso es `O(1)`. `clojure` y `erlang`/`elixir`/`ocaml`/`racket` usan `nth`/`lists:nth`/`Enum.at`/`list-ref`/`nth` propio **para el pivote**, una vez por partición / no traversal-indexed heap; the `nth`-style calls pick the pivot once per partition |
| 2026-12-18 | Limitaciones declaradas / Declared limitations (50) | `awk` de `## ⚠️ Limitaciones conocidas` en los 50 README | 50/50 con la sección; las diferencias de coste quedan inventariadas en la tabla de este registro / 50/50 carry the section; cost differences are inventoried in this record's table |
| 2026-12-18 | Suites nativas / Native suites (50) | `glot test {lang} algorithms/efficient_sort` (el comando del catálogo `glot/data/languages.tsv`) | **50/50 en verde**: 48 en la primera pasada y `groovy` y `kotlin` repetidos porque agotaron el límite de 900 s del bucle (Gradle en frío: 8 y 11 tests, `BUILD SUCCESSFUL in 5s`). Recuentos reales por lenguaje en la tabla siguiente / 50/50 green: 48 first pass, `groovy` and `kotlin` re-run after hitting the loop's 900 s limit |
| 2026-12-18 | README N3 (50) | `grep` de las 13 cabeceras de [`README_Template.md`](../README_Template.md) en los 50 README y cuenta de citas a `docs/evidence/algorithms/efficient_sort` | 13/13 cabeceras en los 50; 35/50 citan el acta de evidencia y 15 no (`ada`, `assembly`, `c`, `clojure`, `common-lisp`, `crystal`, `csharp`, `elm`, `java`, `julia`, `php`, `r`, `raku`, `ruby`, `scala`), que la plantilla solo pide cuando la salida es demasiado larga: no es hallazgo / 13/13 headings in all 50; 35/50 cite the record and 15 do not, which the template only asks for when the output is too long: not a finding |
| 2026-12-18 | Etiquetas de generador formal / Formal generator tags (50) | `grep -E '@param\|@returns?\|@brief\|@throws\|@see\|@since\|@file\|@author\|@deprecated'` sobre las 87 fuentes | 57 en `javascript`, 24 en `lua`, 17 en `php`; ninguna en los otros 47 lenguajes / none in the other 47 |
| 2026-12-18 | Residuos de plantilla / Template leftovers (50) | `grep -iE 'TODO\|FIXME\|XXX\|template\|plantilla\|placeholder\|Lorem\|parameter description\|Description here'` sobre las 87 fuentes | 0 coincidencias. Se anota aparte que `racket` conserva `Add your project documentation here.` en `efficient_sort-doc/scribblings/efficient_sort.scrbl`, el mismo texto que sus módulos 06, 07 y 05 y que el andamiaje `raco`: no se marca / 0 hits. `racket`'s `.scrbl` keeps the same `raco` scaffold text as its modules 05–07: not flagged |
| 2026-12-18 | Estado del árbol / Worktree state (50) | `git -C {lang} status --short` tras las suites | 50/50 limpios / 50/50 clean |
| 2026-12-18 | Estado de idiomaticidad / Idiomaticity state | `docs/ruleset/data/idiomaticity_state.tsv` | 50 filas nuevas de `efficient_sort`, todas `idiomatic`, `blocking_axis` `-`, `deviations_documented` `0`, con el commit verificado de cada submódulo y la fecha de la verificación / 50 new `efficient_sort` rows, all `idiomatic` |
| 2026-12-18 | Referencias del registro / Record links | `test -f` de los seis enlaces del encabezado | 6/6 resuelven / 6/6 resolve |
| 2026-12-18 | Correcciones de comentarios / Comment fixes (25) | `git -C {lang} commit` en el `main` de cada submódulo y `glot test {lang} algorithms/efficient_sort` después del cambio | 25 commits, uno por lenguaje, sobre el `main` de su submódulo y sin rama `align`; 25/25 suites en verde tras el cambio (recuentos en la tabla anterior). El `commit` de las 50 filas del TSV se actualizó al `HEAD` verificado / 25 commits, one per language, on each submodule's `main` and no `align` branch; 25/25 suites green after the change. The `commit` column of the 50 TSV rows was refreshed to the verified `HEAD` |
| 2026-12-18 | Criterios del autor / Author's criteria | Respuesta del autor al barrido / Author's answer to the sweep | Sin documentación de código formal en este pase; comentarios breves, solo para lo nuevo o la restricción no documentada; en `assembly` y `forth`, secuencia de pasos comentada y porqué donde convenga; se registra y **no** se marca como fallo ni desviación; correcciones en un commit por submódulo sobre su `main` / No formal code documentation in this pass; brief comments only; in `assembly` and `forth` the step sequence is commented; recorded and **not** marked as a finding; fixes in one commit per submodule on its `main` |

### Resultado de las suites por lenguaje / Suite result per language

**ES:** Todas las filas se ejecutaron con `glot test {lang} algorithms/efficient_sort`, el comando del catálogo [`glot/data/languages.tsv`](../../glot/data/languages.tsv), y el resultado es la salida real de la suite / **EN:** every row ran `glot test {lang} algorithms/efficient_sort`, the command from the catalogue, and the result is the suite's real output.

| Lenguaje | Resultado / Result |
|---|---|
| `ada` | `Ada tests: 50 passed` |
| `assembly` | `Assembly tests: passed` |
| `ballerina` | `14 passing, 0 failing` |
| `c` | `C tests: passed` |
| `clojure` | `Clojure tests: 15 passed, 499 assertions` |
| `cobol` | `COBOL tests: 828/828 passed across 1 summaries` |
| `common-lisp` | `Common Lisp tests: 463 passed, 0 skipped (463 checks)` |
| `cpp` | `C++ tests: passed` |
| `crystal` | `59 examples, 0 failures, 0 errors, 0 pending` |
| `csharp` | `.NET tests: 35 passed, 0 not executed (35 total)` |
| `d` | `1 modules passed unittests` |
| `dart` | `+56: All tests passed!` |
| `elixir` | `ExUnit: 17 passed, 0 failed, 0 skipped, 0 excluded` |
| `elm` | `TEST RUN PASSED — Passed: 97, Failed: 0` |
| `erlang` | `73 tests, 0 failures` |
| `forth` | `tests runned 314, passed 314, failed 0` |
| `fsharp` | `.NET tests: 12 passed, 0 not executed (12 total)` |
| `gleam` | `12 passed, no failures` |
| `go` | `Go tests: 16 passed, 0 skipped (leaf tests)` |
| `grain` | `Cases: 251 passed, 0 failed, 251 total` |
| `groovy` | `BUILD SUCCESSFUL`; informe JUnit: `tests="8" skipped="0" failures="0" errors="0"` |
| `haskell` | `1 of 1 test suites (1 of 1 test cases) passed.` |
| `haxe` | 18 líneas `OK` / 18 `OK` lines |
| `java` | `Java tests: 11 passed, 0 skipped` |
| `javascript` | `Tests: 144 passed, 144 total` |
| `julia` | `EfficientSort Tests — 762/762` |
| `kotlin` | `BUILD SUCCESSFUL`; informe JUnit: `tests="11" skipped="0" failures="0" errors="0"` |
| `lua` | `Lua tests: 71 passed, 0 pending (71 total)` |
| `nim` | 56 `[OK]`, 0 `FAIL` |
| `ocaml` | `Test Successful in 0.007s. 13 tests run.` |
| `perl` | `Result: PASS` |
| `php` | `OK (59 tests, 798 assertions)` |
| `prolog` | `Prolog tests: 72 passed, 0 failed, 0 timed out, 0 blocked` |
| `purescript` | `All 53 tests passed!` |
| `python` | `Python tests: 93 passed, 0 skipped (93 total)` |
| `r` | `[ FAIL 0 \| WARN 0 \| SKIP 0 \| PASS 471 ]` |
| `racket` | `Racket tests: 6 passed` |
| `raku` | `Result: PASS` |
| `rescript` | `Tests: 141 passed, 141 total` |
| `rexx` | `nr of errors: 0` |
| `ruby` | `Ruby examples: 8 passed, 0 pending (8 total)` |
| `rust` | `18 passed; 0 failed` (el bloque `running 0 tests` es el de doctests / the `running 0 tests` block is the doctest pass) |
| `scala` | `Total number of tests run: 134 — succeeded 134, failed 0` |
| `scheme` | `# of expected passes 332` |
| `swift` | `Executed 7 tests, with 0 failures (0 unexpected)` — XCTest; el bloque final de swift-testing anuncia `0 tests` / XCTest; the trailing swift-testing block reports `0 tests` |
| `tcl-tk` | `Total 74, Passed 74, Skipped 0, Failed 0` |
| `typescript` | `Test Suites: 3 passed, 3 total — Tests: 64 passed, 64 total` |
| `v` | `Summary for all V _test.v files: 1 passed, 1 total` |
| `vala` | TAP: `ok 7` y `# End of efficient_sort tests` |
| `zig` | `Zig tests: 9 passed` |
