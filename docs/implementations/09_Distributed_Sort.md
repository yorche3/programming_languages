---
layout: default
title: Guía 09 — Distributed Sort
nav_exclude: true
---

# 09 — Distributed Sort: referencias y variantes / References and variants

**ES:** Esta guía complementa la [especificación](../core/algorithms/09_Distributed_Sort.md).
Las alternativas explican otras decisiones algorítmicas: no sustituyen las
referencias ni añaden requisitos. El módulo está planificado; no se atribuyen
implementaciones o resultados de pruebas a los lenguajes.

**EN:** This guide complements the [specification](../core/algorithms/09_Distributed_Sort.md).
Alternatives explain other algorithmic decisions: they do not replace the
references or add requirements. The module is planned; no implementations or
test results are attributed to languages.

## 1. Referencia y alternativas / Reference and alternatives

| Algoritmo / Algorithm | Referencia requerida / Required reference | Alternativas informativas / Informational alternatives |
|---|---|---|
| Bucket | `n` intervalos, inserción propia por cubeta / `n` intervals, own insertion sort per bucket | Otras particiones o tamaños de cubeta y otro ordenamiento interno / Other partitions or bucket counts and internal sorts |
| Shell | Brechas `floor(gap / 2)` hasta `1` / Halving gaps down to `1` | Otras secuencias de brechas, con otras cotas / Other gap sequences with different bounds |
| Counting | Conteo acumulado, salida estable de derecha a izquierda / Prefix counts, stable right-to-left output | Reconstruir por frecuencias para claves simples, sin estabilidad observable; desplazar el rango para negativos / Frequency reconstruction for simple keys, without observable stability; offset the range for negatives |
| Radix | LSD decimal, conteo estable por dígito / Decimal LSD, stable counting per digit | MSD o distintas bases; requieren analizar su orden y costes / MSD or other bases; their ordering and costs require separate analysis |

**ES:** Las alternativas con negativos no amplían el dominio común acordado
para este módulo. La estabilidad se comprueba por la construcción del
algoritmo: las cuatro funciones públicas reciben enteros, por lo que dos
iguales no exponen su identidad.

**EN:** Alternatives supporting negatives do not expand this module's agreed
common domain. Stability is checked through algorithm construction: the four
public functions take integers, so equal integers do not expose identity.

### Costes de referencia / Reference costs

**ES:** Documenta primero el peor caso: Counting `O(n + k)` con
`k = max + 1`; Radix `O(n + d(n + b))` con base decimal y `d` pasadas;
Bucket y Shell `O(n²)`. Para `n >= 2`, Counting y Radix también tienen esas
cotas inferiores para los parámetros indicados. Las cotas dependen de acceso
indexado, aritmética elemental y operaciones de almacenamiento de coste
constante o amortizado cuando corresponda.

**EN:** Document the worst case first: Counting `O(n + k)` with `k = max + 1`;
Radix `O(n + d(n + b))` with decimal base and `d` passes; Bucket and Shell
`O(n²)`. For `n >= 2`, Counting and Radix also have those lower bounds for the
stated parameters. The bounds depend on indexed access, elementary arithmetic,
and constant or amortized constant-time storage operations where applicable.

## 2. Adaptaciones por lenguaje / Language adaptations

**ES:** Las opciones de representación son un eje distinto de elegir otro
algoritmo. Un array mutable puede actualizarse; una secuencia inmutable puede
devolver una nueva. Cuenta también las copias y la pila reales: el espacio
`O(1)` de Shell describe el trabajo in-place, no una copia de entrada.
`count` y las cubetas pueden usar almacenamiento auxiliar apropiado, pero
los recorridos, el conteo, la distribución y la inserción dentro de cubetas
son propios; no se usa un ordenamiento de biblioteca.

**EN:** Representation choices are separate from choosing a different
algorithm. A mutable array can be updated; an immutable sequence can return a
new one. Count actual copies and stack use too: Shell's `O(1)` space describes
in-place work, not an input copy. Counts and buckets may use suitable auxiliary
storage, but traversal, counting, distribution, and insertion inside buckets
are own code; no library sort is used.

**ES:** La fórmula de cubetas y los acumulados son enteros matemáticos. En
tipos acotados, evita desbordar `max + 1`, productos, índices y la siguiente
potencia decimal; documenta el método utilizado. Un rango grande exige memoria
proporcional al máximo en la referencia de Counting. Una entrada vacía es
distinta de la ausencia y los valores negativos están fuera del dominio común.

**EN:** The bucket formula and prefix sums use mathematical integers. With
bounded types, avoid overflowing `max + 1`, products, indices, and the next
decimal power; document the method. A large range needs memory proportional to
the maximum in the Counting reference. Empty input differs from absence, and
negative values are outside the common domain.

## 3. Validación / Validation

**ES:** Identifica cada función del módulo y ejecuta para ella los casos
comunes y sus casos específicos, aislando las entradas mutables. La suite
puede compartir helpers sin exigir una interfaz o despachador en producción. Revisa
la pasada estable, los valores iguales y descendentes en una misma cubeta, el
último intervalo, el fin de las brechas en `1` y que no se sustituyan algoritmos
por biblioteca. La cota de peor caso se justifica revisando el algoritmo y la
representación, no con el tiempo de un caso aislado.
En el README declara representación, mutabilidad, indicador, aritmética segura,
costes y variantes idiomáticas realmente usadas.

**EN:** Identify each module function and run the shared cases and its specific
cases for it, isolating mutable inputs. The suite may share helpers without
requiring a production interface or dispatcher. Review the stable
pass, equal and descending values in one bucket, the last interval, the gap
ending at `1`, and that no algorithm is replaced with a library. Justify the
worst-case bound by reviewing the algorithm and representation, not by timing
a single example. The README states the actual
representation, mutability, indicator, safe arithmetic, costs, and idiomatic
adaptations.

## 4. Familias y formas de estado / Families and state representations

**ES:** Las [familias prácticas](../ruleset/PARADIGM_FAMILIES.md) orientan
la adaptación; no garantizan acceso, actualización ni complejidad de una
colección concreta. Las cuatro funciones y sus referencias siguen siendo las
de la especificación, no una interfaz común.

**EN:** The [practical families](../ruleset/PARADIGM_FAMILIES.md) guide
adaptation; they do not guarantee access, update, or complexity of a particular
collection. The four functions and references remain those of the
specification, not a common interface.

| Grupo / Group | Estado y recorrido / State and traversal |
|---|---|
| F1–F4, V1 | Buffers mutables: cubetas y conteos propios; Shell puede operar sobre la entrada o una copia cuando el contrato lo permite / Mutable buffers: own buckets and counts; Shell may operate on input or a copy when the contract permits |
| F5–F7, V2 | Reconstrucción o almacenamiento con actualización disponible: conservar orden de cubetas, acumulados y pasada estable / Reconstruction or available update-capable storage: preserve bucket order, prefix counts, and stable pass |
| F8 | Clase transversal que conserva V1; no añade otra variante obligatoria / Cross-cutting class retaining V1; no additional mandatory variant |
| F9, V4 | Entrada concreta y salida calculada, con distribución, conteo y colocación expresados como relaciones / Ground input and computed output, expressing distribution, counting, and placement as relations |

**ES:** Cada fila necesita un soporte cuya lectura y escritura cumplan las
hipótesis del coste afirmado. En Shell, copiar la secuencia añade `O(n)`
espacio aunque el trabajo in-place use `O(1)` auxiliar. Una lista enlazada
indexada por recorridos o un vector persistente con actualizaciones no
constantes puede exceder las cotas de referencia; se contabiliza y no se
presenta como si las cumpliera. En memoria manual también se cuentan buffers,
propiedad y liberación ante fallos.

**EN:** Each row needs storage whose reads and writes satisfy the claimed
cost assumptions. In Shell, copying the sequence adds `O(n)` space even when
in-place work uses `O(1)` auxiliary space. A linked list indexed by traversal
or a persistent vector with nonconstant updates may exceed reference bounds;
account for it and do not claim those bounds. With manual memory also account
for buffers, ownership, and release on failure.

## 5. Una pasada estable con estado explícito / A stable pass with explicit state

**ES:** La colocación de Counting también puede expresar las actualizaciones
como valores nuevos. El esquema recibe conteos **ya acumulados**, asigna desde
la derecha y conserva el orden de iguales. `set` es una operación conceptual
de actualización: si crea una copia completa o tiene coste logarítmico, el
coste resultante debe analizarse y puede no cumplir la referencia.

**EN:** Counting's placement can also express updates as new values. The
sketch receives **already accumulated** counts, assigns from right to left,
and preserves the order of equals. `set` is a conceptual update: if it copies
the whole collection or costs logarithmic time, analyze the resulting cost,
which may not meet the reference.

```pseudocode
place_stably(input, prefix_counts, output, i)
    if i < 0: return output
    value = input[i]
    position = prefix_counts[value] - 1
    next_output = set(output, position, value)
    next_counts = set(prefix_counts, value, position)
    return place_stably(input, next_counts, next_output, i - 1)
```

**ES:** `output` tiene tamaño `n` y la llamada comienza en `n - 1`. Radix
usa la misma propiedad por dígito, sin sustituir sus pasadas decimales. Este
fragmento no reemplaza la construcción de conteos ni valida por sí solo
dominio y aritmética. La pila recursiva cuenta salvo optimización garantizada.

**EN:** `output` has size `n` and the call starts at `n - 1`. Radix uses the
same property per digit without replacing its decimal passes. This fragment
does not replace count construction or validate domain and arithmetic by
itself. Recursive stack use counts unless optimization is guaranteed.

## 6. Cubetas y Shell con secuencias persistentes / Buckets and Shell with persistent sequences

**ES:** Una cubeta puede ordenarse con inserción propia sobre una lista
inmutable. Se procesan sus valores en orden de llegada y se inserta cada uno
después de los iguales: la condición estricta preserva ese orden. No se
sustituye la distribución en `n` intervalos ni se usa sort de biblioteca.

**EN:** A bucket can be sorted with own insertion over an immutable list.
Process its values in arrival order and insert each after equal values: the
strict condition preserves that order. This does not replace distribution
into `n` intervals or use a library sort.

```pseudocode
insert_stable(sorted, value)
    if sorted is empty: return singleton(value)
    if value < head(sorted): return prepend(value, sorted)
    return prepend(head(sorted), insert_stable(tail(sorted), value))

sort_bucket(bucket)
    sorted = empty list
    for value in bucket in arrival order
        sorted = insert_stable(sorted, value)
    return sorted
```

**ES:** En una cubeta de `b` elementos, la inserción recorre hasta `b`
posiciones por valor y puede requerir `O(b²)` trabajo y asignaciones totales;
la recursión también puede ocupar pila. Esa cuenta no incluye la creación
de cubetas ni la concatenación de resultados.

**EN:** In a bucket of `b` elements, insertion traverses up to `b` positions
per value and can require `O(b²)` work and total allocations; recursion may
also use stack. That count excludes bucket creation and concatenation.

**ES:** Shell conserva sus brechas por mitades y sus desplazamientos aunque
una actualización produzca una nueva versión de la secuencia. El siguiente
fragmento expresa **una inserción** de la pasada para `gap`, no una llamada
a inserción de biblioteca:

**EN:** Shell retains its halving gaps and shifts even when an update produces
a new sequence version. The following fragment expresses **one insertion**
of the pass for `gap`, not a library insertion call:

```pseudocode
insert_at_gap(state, i, gap)
    value = state[i]
    j = i
    while j >= gap and state[j - gap] > value
        state = set(state, j, state[j - gap])
        j = j - gap
    return set(state, j, value)
```

**ES:** Una implementación persistente debe contabilizar el coste de cada
`set`, las versiones y la pila. Si ese soporte no permite las cotas exigidas,
no se afirma que las cumple; se investiga una representación viable o se
documenta el bloqueo, sin cambiar el algoritmo silenciosamente.

**EN:** A persistent implementation must count each `set`, versions, and
stack. If storage cannot meet the required bounds, do not claim that it does;
investigate a viable representation or document the blocker without silently
changing the algorithm.

## 7. Radix: otra distribución por dígito / Radix: another digit distribution

**ES:** La referencia usa **conteo acumulado** y colocación estable por
dígito. Como comparación informativa, se pueden distribuir los valores en
diez secuencias según el dígito y concatenarlas en orden. Es estable si
cada secuencia conserva el orden de entrada, pero **no sustituye** el
conteo exigido en la referencia.

**EN:** The reference uses **prefix counts** and stable placement per digit.
For informational comparison, values can be distributed into ten sequences
by digit and concatenated in order. It is stable if each sequence preserves
input order, but **does not replace** the required counting reference.

```pseudocode
digit_buckets_pass(input, exp)
    groups = 10 empty sequences
    for value in input
        digit = div(value, exp) mod 10
        append value to groups[digit]
    output = empty sequence
    for digit = 0 to 9
        append all values of groups[digit] to output
    return output
```

**ES:** Una pasada así cuesta `O(n + 10)` con inserciones amortizadas
constantes y recorridos lineales, pero usa las cubetas y la salida; sus costes
reales dependen del almacenamiento. Las pasadas LSD siguen de menor a mayor
dígito y necesitan aritmética que no desborde.

**EN:** Such a pass takes `O(n + 10)` with amortized constant-time appends
and linear traversal, but uses buckets and output; actual costs depend on
storage. LSD passes still go from least to most significant digit and need
arithmetic that does not overflow.
