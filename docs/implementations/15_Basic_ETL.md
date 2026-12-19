---
layout: default
title: Guía 15 — Basic ETL
nav_exclude: true
---

# 15 — ETL: asociación y variantes / Association and variants

**ES:** Esta guía complementa la
[especificación](../core/text/15_Basic_ETL.md). El contrato y los fixtures
son normativos allí; esta página compara estrategias sin afirmar que ya
estén implementadas en los lenguajes.

**EN:** This guide complements the
[specification](../core/text/15_Basic_ETL.md). The contract and fixtures
there are normative; this page compares strategies without claiming that
languages already implement them.

## 1. Referencia y alternativas / Reference and alternatives

| Aspecto / Aspect | Referencia / Reference | Alternativa / Alternative |
|---|---|---|
| Lectura y carga / Read and load | Archivos completos mediante módulo 14 / Complete files through module 14 | Otra representación interna que respete sus operaciones y errores / Another internal representation respecting its operations and errors |
| Filtrado / Filtering | `searching.linear_search` sobre permitidos / `searching.linear_search` over allowed IDs | Otra búsqueda propia solo si se satisfacen sus precondiciones y se contabiliza su preparación / Another own search only if its preconditions hold and preparation is counted |
| Orden / Ordering | `naive_sort.selection_sort` sobre copia de IDs / `naive_sort.selection_sort` on a copy of IDs | Otro ordenamiento previo propio que admita todo el dominio / Another prior own sort supporting the entire domain |
| Asociación / Association | Primera fila libre con cada ID, en orden de entrada / First unused row for each ID, in input order | Agrupar filas mediante recorridos propios y consumir cada grupo en orden / Group rows with own traversals and consume each group in order |

**ES:** `binary_search`, por ejemplo, requiere que los permitidos estén
ordenados. Debe ordenarse una copia con un algoritmo propio compatible y
contar esa preparación; no se modifica `allowed_ids`. Un algoritmo como
counting sort no es una sustitución universal: su rango de memoria debe ser
viable para la entrada y el dominio del contrato. No se usa un buscador o
sort de biblioteca para evitar esas condiciones.

**EN:** `binary_search`, for example, requires sorted allowed IDs. Sort a
copy with a compatible own algorithm and count preparation; do not mutate
`allowed_ids`. An algorithm such as counting sort is not a universal
substitute: its memory range must be feasible for the input and contract
domain. Do not use library search or sort to avoid these conditions.

## 2. Reconstrucción estable / Stable reconstruction

**ES:** Dado `retained = [(2, Ana), (-1, Zoé), (2, Beto)]`, ordenar solo
los IDs produce `[-1, 2, 2]`. Cada búsqueda de fila comienza al principio
y salta las posiciones ya usadas:

```text
ID    primera fila libre / first unused row    usadas / used
-1    posición / position 1: (-1, Zoé)         [false, true, false]
 2    posición / position 0: (2, Ana)          [true,  true, false]
 2    posición / position 2: (2, Beto)         [true,  true, true]
```

**ES:** Repetir un ID no repite la primera fila: la marca la excluye.
Recorrer en orden de entrada toma antes a Ana que a Beto; no depende de la
estabilidad del sort de enteros. Con `R` filas retenidas, esta reconstrucción
cuesta `O(R²)` tiempo y `O(R)` marcas, además de la copia de IDs, el sort,
los filtros y la I/O.

**EN:** Repeating an ID does not repeat the first row: the mark excludes it.
Scanning in input order takes Ana before Beto; this does not depend on
integer-sort stability. With `R` retained rows, reconstruction costs
`O(R²)` time and `O(R)` marks, in addition to the ID copy, sort, filtering,
and I/O.

**ES:** Como alternativa, se pueden formar grupos propios de filas por ID
y recorrer cada grupo en orden de llegada. Construir y localizar grupos
también tiene coste; si se localizan linealmente, no se puede afirmar tiempo
constante. Ordenar registros mediante un comparador de biblioteca, ordenar
solo IDs sin reconstruir registros, o usar un sort de filas que evita la
dependencia numérica **no cumple** el contrato.

**EN:** Alternatively, form own groups of rows by ID and traverse each group
in arrival order. Building and locating groups also has a cost; linear
lookup cannot be claimed constant-time. Sorting records with a library
comparator, sorting only IDs without rebuilding records, or using a row sort
that bypasses the numeric dependency does **not** satisfy the contract.

## 3. Familias y representación / Families and representation

**ES:** Las [familias prácticas](../ruleset/PARADIGM_FAMILIES.md) orientan
adaptaciones; no obligan a una clase, interfaz o tipo suma adicional.

**EN:** The [practical families](../ruleset/PARADIGM_FAMILIES.md) guide
adaptations; they do not require an additional class, interface, or sum type.

| Grupo / Group | Opciones y límites / Options and limits |
|---|---|
| F1–F4, V1 | Registros o pares, arrays y marcas; encapsular según el lenguaje / Records or pairs, arrays and marks; encapsulate as appropriate |
| F5–F7, V2 | Pares y recorridos funcionales con estado explícito; contar copias y acceso no constante / Pairs and functional traversals with explicit state; count copies and nonconstant access |
| F8 | Adaptación transversal sin exigir dos paradigmas / Cross-cutting adaptation without requiring two paradigms |
| F9, V4 | Relaciones y datos concretos; conservar orden de soluciones y propagar fallos de I/O / Ground relations and data; preserve solution order and propagate I/O failures |

**ES:** Los rechazos pueden representarse con pares, registros o mecanismos
idiomáticos equivalentes. No se exige `Option`/`Result` de Fase 4. En
lenguajes sin excepción nativa se adapta el fallo conforme a la política de
errores del lenguaje, sin convertirlo en una lista vacía de rechazos.

**EN:** Rejections may use pairs, records, or equivalent idiomatic mechanisms.
Phase 4 `Option`/`Result` is not required. In languages without native
exceptions, adapt failure to the language's error policy without converting
it into an empty rejection list.

## 4. Límites numéricos y pruebas / Numeric boundaries and tests

**ES:** Verifica signo, presencia de dígitos y rango **antes** de una
conversión que pueda desbordar. Se puede usar un acumulador más amplio si
existe, o comparar magnitudes decimales normalizadas con los límites de 32
bits antes de convertir. No se debe aceptar un entero truncado, saturado o
convertido parcialmente.

**EN:** Check sign, presence of digits, and range **before** a conversion
that may overflow. A wider accumulator may be used if available, or compare
normalized decimal magnitudes with the 32-bit limits before conversion. Do
not accept a truncated, saturated, or partially converted integer.

**ES:** Copia los fixtures canónicos en el submódulo preservando UTF-8 y
LF, y compara bytes de salida y lista completa de rechazos. Añade pruebas
para límites de 32 bits, duplicados, filtro vacío, precedencia de errores,
CRLF y ausencia de LF final. Escribe solo en rutas temporales aisladas.
Si falta `searching` u otra dependencia propia, registra el bloqueo sin
copiarla ni sustituirla por una biblioteca.

**EN:** Copy canonical fixtures into the submodule preserving UTF-8 and LF,
and compare output bytes and the complete rejection list. Add tests for
32-bit boundaries, duplicates, empty filters, error precedence, CRLF, and
missing final LF. Write only to isolated temporary paths. If `searching` or
another own dependency is missing, record the blocker without copying it or
substituting a library.
