---
layout: default
title: 09 — Distributed Sort
description: Novena especificación / Ninth specification — Conteo, dígitos, cubetas y brechas / Counting, digits, buckets, and gaps
nav_order: 5
parent: Algoritmos Puros / Algorithms Pure
grand_parent: Core
---

# 🚀 09 — Distributed Sort

> [← Volver a 08_Efficient_Sort](08_Efficient_Sort.md)  
> [↑ Volver a inicio / Back to home](../../index.md)

---

## 🎯 Objetivo / Objective

| Español | English |
|---------|---------|
| Implementar **Counting Sort**, **Radix Sort**, **Bucket Sort** y **Shell Sort** sobre **secuencias indexables**. Los tres primeros aprovechan el conteo, los dígitos o la distribución en cubetas; Shell Sort es comparativo y usa inserciones con brechas. Estudia cuándo las hipótesis de distribución o rango permiten superar la cota $\Omega(n \log n)$ aplicable a ordenamientos basados únicamente en comparaciones. | Implement **Counting Sort**, **Radix Sort**, **Bucket Sort**, and **Shell Sort** over **indexable sequences**. The first three exploit counting, digits, or bucket distribution; Shell Sort is comparison-based and uses gapped insertions. Study when distribution or range assumptions allow surpassing the $\Omega(n \log n)$ bound for comparison-only sorting. |

---

## 🧭 Cómo leer este módulo / How to read this module

**ES:** Después de [Efficient Sort](08_Efficient_Sort.md), compara cómo
contar, distribuir por dígitos o por intervalos evita ordenar únicamente por
comparaciones. Shell es distinto: sigue comparando, pero reorganiza la entrada
con brechas. La especificación fija una referencia por algoritmo; la
[guía](../../implementations/09_Distributed_Sort.md) distingue otras variantes
de las adaptaciones por lenguaje. El módulo está planificado, no homologado.

**EN:** After [Efficient Sort](08_Efficient_Sort.md), compare how counting,
digit passes, and range distribution avoid sorting exclusively by comparisons.
Shell is different: it still compares, but reorganizes input with gaps. The
specification fixes one reference per algorithm; the
[guide](../../implementations/09_Distributed_Sort.md) separates other variants
from language adaptations. This module is planned, not homologated.

## 🧠 Fundamento teórico y modelo conceptual / Theoretical foundation and conceptual model

**ES:** Ordenar conserva cada aparición y produce una secuencia no
decreciente. **Estabilidad** significa conservar el orden relativo de
elementos de igual clave; con enteros indistinguibles se razona usando
etiquetas como `2a` y `2b`, que no son entradas adicionales del módulo.
Counting y cada pasada LSD deben ser estables. Shell no promete estabilidad.

**EN:** Sorting preserves every occurrence and produces a nondecreasing
sequence. **Stability** means preserving the relative order of equal-key
elements; with indistinguishable integers, reason using tags such as `2a`
and `2b`, which are not additional module inputs. Counting and every LSD
pass must be stable. Shell does not promise stability.

### Counting: frecuencias y posiciones / Counting: frequencies and positions

**ES:** Para `[2a, 0, 2b, 1]`, contar da `[1, 1, 2]` para las claves
`0, 1, 2`. Sus acumulados `[1, 2, 4]` indican el final exclusivo de cada
grupo. Se lee la entrada de derecha a izquierda y se decrementa el acumulado:

**EN:** For `[2a, 0, 2b, 1]`, counts for keys `0, 1, 2` are `[1, 1, 2]`.
Their prefix sums `[1, 2, 4]` give each group's exclusive end. Read input
right to left, decrementing the prefix sum:

```text
2b -> output[3]   1 -> output[1]   0 -> output[0]   2a -> output[2]
result / resultado: [0, 1, 2a, 2b]
```

**ES:** Así cada elemento ocupa una posición libre de su grupo y los iguales
conservan su orden. Para `n >= 2` y `k = max + 1`, la referencia recorre la
entrada y la tabla completa: su coste temporal es `Θ(n + k)`, también en el
peor caso. Usa `O(n + k)` espacio auxiliar; un máximo enorme puede hacerla
poco práctica.

**EN:** Each item fills a free position in its group and equals keep their
order. For `n >= 2` and `k = max + 1`, the reference scans the input and the
entire table: its time cost is `Θ(n + k)`, including the worst case. It uses
`O(n + k)` auxiliary space; a very large maximum can make this impractical.

### Radix LSD: un dígito a la vez / Radix LSD: one digit at a time

```text
input / entrada:    [21, 12, 11]
unidades / units:   [21, 11, 12]
decenas / tens:     [11, 12, 21]
```

**ES:** Tras cada pasada estable quedan ordenados los dígitos procesados,
del menos al más significativo. La estabilidad conserva el orden por unidades
al agrupar por decenas. Para `n >= 2`, base `b = 10` y `d` pasadas
efectivamente realizadas, la búsqueda del máximo y las pasadas cuestan
`Θ(n + d(n + b))` en el peor caso y también en cualquier entrada con esos
parámetros. Si el máximo es cero, `d = 0` y solo se recorre la entrada para
hallarlo. Con `d >= 1`, se simplifica a `Θ(d(n + b))`. El espacio auxiliar es
`O(n + b)`, suponiendo operaciones de dígito de coste constante.

**EN:** After each stable pass, the processed digits are ordered, from least
to most significant. Stability preserves unit ordering when grouping by tens.
For `n >= 2`, base `b = 10`, and `d` passes actually performed, finding the
maximum and the passes cost `Θ(n + d(n + b))` in the worst case and for any
input with those parameters. If the maximum is zero, `d = 0` and only the
input scan is needed to find it. For `d >= 1`, this simplifies to
`Θ(d(n + b))`. Auxiliary space is `O(n + b)`, assuming constant-cost digit
operations.

### Bucket: distribuir y reunir / Bucket: distribute and gather

**ES:** La referencia usa `n` cubetas para `n > 1` y asigna
`floor(x * n / (max + 1))`. Con `[8, 2, 4, 1]`, `n = 4` y `max = 8`:

**EN:** The reference uses `n` buckets for `n > 1` and assigns
`floor(x * n / (max + 1))`. With `[8, 2, 4, 1]`, `n = 4` and `max = 8`:

```text
bucket 0: [2, 1] -> [1, 2]    bucket 1: [4]
bucket 2: []                   bucket 3: [8]
concatenate / concatenar -> [1, 2, 4, 8]
```

**ES:** Los intervalos de cubeta están ordenados; una inserción propia ordena
cada cubeta antes de concatenarlas. El peor caso de la referencia es `O(n²)`:
pueden acumularse muchos valores en orden inverso dentro de una misma cubeta.
Por ejemplo:

**EN:** Bucket intervals are ordered; a manual insertion sort orders each
bucket before concatenation. The reference's worst case is `O(n²)`: many
values can accumulate in reverse order inside one bucket. For example:

```text
input / entrada: [2, 1, 0, 16]   n = 4, max = 16
bucket 0: [2, 1, 0] -> [0, 1, 2]    bucket 3: [16]
result / resultado: [0, 1, 2, 16]
```

**ES:** Sea `nᵢ` el tamaño de cada cubeta: `O(n + Σnᵢ²)` es una cota por
distribución; el coste esperado puede ser lineal bajo hipótesis adecuadas.
Valores iguales en una cubeta no provocan por sí solos el peor caso de
inserción. El espacio auxiliar es `O(n)`. Las cotas suponen aritmética
constante y añadir al final en tiempo constante amortizado.

**EN:** If `nᵢ` is each bucket's size, `O(n + Σnᵢ²)` bounds time by
distribution; expected cost can be linear under suitable assumptions. Equal
values in one bucket do not by themselves trigger insertion's worst case.
Auxiliary space is `O(n)`. The bounds assume constant-time arithmetic and
amortized constant-time append.

### Shell: inserciones con brechas / Shell: gapped insertions

```text
[12, 34, 54, 2, 3]  gap = 2 -> [3, 2, 12, 34, 54]
[3, 2, 12, 34, 54]  gap = 1 -> [2, 3, 12, 34, 54]
```

**ES:** Cada pasada ordena por inserción las subsecuencias separadas por
`gap`; al reducir la brecha hasta `1`, la última pasada ordena toda la
secuencia. Para la secuencia por mitades de este módulo, el peor caso es
`O(n²)` y se usan `O(1)` variables auxiliares, sin contar una copia opcional.
Otras brechas tienen otros análisis: no se trasladan sus cotas a esta referencia.

**EN:** Each pass insertion-sorts subsequences separated by `gap`; reducing
the gap to `1` makes the final pass sort the whole sequence. For this module's
halving sequence, worst-case time is `O(n²)` with `O(1)` auxiliary variables,
excluding an optional copy. Other gap sequences have different analyses; do
not transfer their bounds to this reference.

**ES:** Una entrada que retrasa el trabajo hasta la última pasada ilustra
por qué no se garantiza una cota menor para estas brechas:

**EN:** An input that postpones work until the final pass illustrates why
these gaps do not guarantee a smaller bound:

```text
[4, 0, 5, 1, 6, 2, 7, 3]  gap = 4 -> unchanged / sin cambios
[4, 0, 5, 1, 6, 2, 7, 3]  gap = 2 -> unchanged / sin cambios
[4, 0, 5, 1, 6, 2, 7, 3]  gap = 1 -> [0, 1, 2, 3, 4, 5, 6, 7]
```

**ES:** En entradas mayores de longitud potencia de dos con la misma
disposición, las brechas pares mantienen separados los valores altos y bajos;
la última pasada necesita un número cuadrático de desplazamientos. Esto
describe la referencia, no toda variante de Shell.

**EN:** On larger power-of-two-length inputs with the same arrangement,
even-gap passes keep high and low values separate; the last pass needs a
quadratic number of shifts. This describes the reference, not every Shell
variant.

---

## 📝 Especificación / Specification

### 📋 Enunciado / Problem Statement

| Español | English |
|---|---|
| Crear `distributed_sort` con `counting_sort(arr)`, `radix_sort(arr)`, `bucket_sort(arr)` y `shell_sort(arr)`. Los cuatro reciben una **secuencia indexable de enteros no negativos** y devuelven sus valores en orden ascendente, conservando duplicados. La representación se declara en el README. Una entrada nula devuelve el indicador de fallo del lenguaje/API, sin excepciones. Los negativos quedan fuera del dominio común. | Create `distributed_sort` with `counting_sort(arr)`, `radix_sort(arr)`, `bucket_sort(arr)`, and `shell_sort(arr)`. All four take an **indexable sequence of non-negative integers** and return its values in ascending order, preserving duplicates. Declare the representation in the README. Null input returns the language/API's failure indicator without exceptions. Negative values are outside the common domain. |

### Algoritmos esperados / Expected algorithms

| Algoritmo | Estrategia | Tiempo en el peor caso / Worst-case time | Requisito clave |
|-----------|------------|---------------------|-----------------|
| `bucket_sort(arr)` | `n` cubetas por rango, inserción propia y concatenación | $O(n^2)$ | Corrección para todo el dominio común |
| `shell_sort(arr)` | Insertion sort con brechas por mitades ($gap = \lfloor gap / 2 \rfloor$) | $O(n^2)$ peor caso | Comparativo, $O(1)$ auxiliar sin copia |
| `counting_sort(arr)` | Tabla de conteo acumulado y colocación estable | $O(n + k)$; $k = max + 1$ | Tabla de tamaño $k$ |
| `radix_sort(arr)` | Counting sort estable por dígito (LSD: menos a más significativo) | $O(n + d(n + b))$; $d$ pasadas, base $b = 10$ | Enteros no negativos |

**ES:** Este es el orden de implementación: primero las referencias de peor
caso cuadrático y después Counting y Radix, cuyos costes dependen también del
rango o de los dígitos. El orden no implica que Counting o Radix sean siempre
más rápidos para cualquier entrada.

**EN:** This is the implementation order: first the references with quadratic
worst cases, then Counting and Radix, whose costs also depend on the range or
digits. The order does not imply that Counting or Radix are always faster for
every input.

**ES:** Para `n >= 2`, las referencias de Counting y Radix también alcanzan
las cotas inferiores `Ω(n + k)` y `Ω(n + d(n + b))`, respectivamente: por eso
se expresan con `Θ` en el fundamento. Son cotas de esas referencias y sus
parámetros, no cotas inferiores universales para todo algoritmo de
ordenamiento. Para vacío o un elemento, ambas retornan antes de construir
tablas o ejecutar pasadas.

**EN:** For `n >= 2`, the Counting and Radix references also attain the lower
bounds `Ω(n + k)` and `Ω(n + d(n + b))`, respectively, hence the `Θ` bounds
in the foundation. These are bounds for those references and parameters, not
universal lower bounds for every sorting algorithm. Both return before building
tables or performing passes for empty or single-element input.

### Declaración del contrato / Contract declaration

**ES:** El módulo expone cada algoritmo por su propio nombre, como
`distributed_sort.bucket_sort` y `distributed_sort.counting_sort`, usando la
notación idiomática del lenguaje. Cada operación recibe una secuencia y
devuelve el resultado indicado arriba; compartir esa forma **no exige** una
interfaz, tipo de contrato aparte, selector ni despachador `sort`. Tampoco
se impone un archivo por algoritmo. El módulo declara sus operaciones en la
forma propia del lenguaje y documenta sus adaptaciones en el README, según
[`AGENT_Template.md`](../../AGENT_Template.md).
La notación `módulo.algoritmo` es conceptual: por ejemplo, en C una cabecera
no crea por sí sola un espacio de nombres para el enlazador.

**EN:** The module exposes each algorithm under its own name, such as
`distributed_sort.bucket_sort` and `distributed_sort.counting_sort`, using
the language's idiomatic notation. Each operation takes a sequence and returns
the result specified above; sharing that shape **does not require** an
interface, separate contract type, selector, or `sort` dispatcher. Nor is one
file per algorithm required. The module declares its operations in the
language's own form and documents adaptations in the README, per
[`AGENT_Template.md`](../../AGENT_Template.md).
The `module.algorithm` notation is conceptual: for example, in C a header
does not by itself create a linker namespace.

**ES:** La suite identifica cada algoritmo y ejecuta los casos comunes para
cada uno, además de sus casos específicos. Puede compartir casos o helpers
de prueba sin introducir una abstracción en el código de producción; aísla
las entradas cuando una operación puede modificarlas.

**EN:** The suite identifies each algorithm and runs the common cases for
each, as well as their specific cases. It may share cases or test helpers
without introducing a production-code abstraction; it isolates inputs when
an operation may mutate them.

> **ES:** Las precondiciones **no se borran**: el dominio común es no negativo;
> `counting_sort` necesita una tabla proporcional al máximo. La distribución
> uniforme beneficia el coste esperado de `bucket_sort`, pero no es requisito
> para que ordene correctamente. Las cuatro referencias se prueban por separado.
>
> **EN:** Preconditions are **not erased**: the common domain is non-negative;
> `counting_sort` needs a table proportional to the maximum. Uniform distribution
> benefits `bucket_sort`'s expected cost but is not required for correctness.
> All four references are tested separately.

### Variantes de implementación / Implementation variants

**ES:** La [guía complementaria](../../implementations/09_Distributed_Sort.md)
compara las referencias con otras decisiones algorítmicas y con formas de
expresarlas según la representación y el paradigma. Las alternativas que no
cumplen la referencia son informativas; no se exige implementarlas.

**EN:** The [companion guide](../../implementations/09_Distributed_Sort.md)
compares the references with other algorithmic choices and ways to express
them according to representation and paradigm. Alternatives that do not
meet the reference are informational; they are not required.

### Pseudocódigo / Pseudocode

```pseudocode
container distributed_sort
    .- bucket_sort(arr)
        if arr is null return failure_indicator
        n = size(arr)
        if n <= 1 return arr
        max_val = maximum(arr)
        buckets = n empty sequences
        for x in arr
            index = floor(x * n / (max_val + 1))
            append x to buckets[index]
        output = empty sequence
        for bucket in buckets
            insertion_sort(bucket)
            append all bucket values to output
        return output

    .- shell_sort(arr)
        if arr is null return failure_indicator
        n = size(arr)
        gap = div(n, 2)
        while gap > 0
            for i = gap to n - 1
                temp = arr[i]
                j = i
                while j >= gap and arr[j - gap] > temp
                    arr[j] = arr[j - gap]
                    j = j - gap
                arr[j] = temp
            gap = div(gap, 2)
        return arr

    .- counting_sort(arr)
        if arr is null return failure_indicator
        if size(arr) <= 1 return arr
        max_val = maximum(arr)
        count = sequence(max_val + 1, 0)
        output = sequence(size(arr), 0)

        for x in arr
            count[x] = count[x] + 1
        for i = 1 to max_val
            count[i] = count[i] + count[i - 1]
        for i = size(arr) - 1 down to 0
            output[count[arr[i]] - 1] = arr[i]
            count[arr[i]] = count[arr[i]] - 1
        return output

    .- radix_sort(arr)
        if arr is null return failure_indicator
        if size(arr) <= 1 return arr
        max_val = maximum(arr)
        exp = 1
        while div(max_val, exp) > 0
            arr = counting_sort_by_digit(arr, exp)
            if exp > div(max_val, 10): break
            exp = exp * 10
        return arr

    .- maximum(arr)                         # helper propio; arr no vacío
        result = arr[0]
        for i = 1 to size(arr) - 1
            if arr[i] > result: result = arr[i]
        return result

    .- insertion_sort(arr)                  # helper propio para cubetas
        for i = 1 to size(arr) - 1
            key = arr[i]
            j = i - 1
            while j >= 0 and arr[j] > key
                arr[j + 1] = arr[j]
                j = j - 1
            arr[j + 1] = key
        return arr

    .- counting_sort_by_digit(arr, exp)
        count = sequence(10, 0)
        output = sequence(size(arr), 0)
        for x in arr
            digit = div(x, exp) mod 10
            count[digit] = count[digit] + 1
        for i = 1 to 9
            count[i] = count[i] + count[i - 1]
        for i = size(arr) - 1 down to 0
            digit = div(arr[i], exp) mod 10
            output[count[digit] - 1] = arr[i]
            count[digit] = count[digit] - 1
        return output
end container
```

**ES:** Los cálculos de índices, `max_val + 1`, productos y potencias se
expresan matemáticamente: la implementación debe evitar desbordamiento en el
dominio representable del lenguaje. `insertion_sort` es un helper propio con
desplazamientos como en 05; no delega la ordenación en la biblioteca.
Una salida nueva o una modificación in-place deben conservar el contrato.

**EN:** Index calculations, `max_val + 1`, products, and powers are expressed
mathematically: implementations must avoid overflow within the language's
representable domain. `insertion_sort` is an own helper using shifts as in 05;
it does not delegate sorting to a library. A new output or in-place update
must preserve the contract.

## 🧪 Casos de prueba / Test Cases

| Algoritmo | Entrada | Salida esperada |
|-----------|---------|----------------|
| `counting_sort` | `[4, 2, 2, 8, 3, 3, 1]` | `[1, 2, 2, 3, 3, 4, 8]` |
| `radix_sort` | `[170, 45, 75, 90, 802, 24, 2, 66]` | `[2, 24, 45, 66, 75, 90, 170, 802]` |
| `shell_sort` | `[12, 34, 54, 2, 3]` | `[2, 3, 12, 34, 54]` |
| `counting_sort` | `[0, 0, 1, 0]` | `[0, 0, 0, 1]` |
| `bucket_sort` | `[8, 2, 4, 1]` | `[1, 2, 4, 8]` |
| `bucket_sort` | `[5, 5, 5, 5]` | `[5, 5, 5, 5]` |
| `bucket_sort` | `[2, 1, 0, 16]` | `[0, 1, 2, 16]` |
| `bucket_sort`, `radix_sort` | `[1000, 0, 10, 1000]` | `[0, 10, 1000, 1000]` |
| `radix_sort` | `[21, 12, 11]` | `[11, 12, 21]` |
| `radix_sort` | `[0, 0]` | `[0, 0]` |
| `shell_sort` | `[4, 0, 5, 1, 6, 2, 7, 3]` | `[0, 1, 2, 3, 4, 5, 6, 7]` |
| Todos / All | Secuencia vacía `[]` y unitaria `[5]`<br>Empty `[]` and single-element `[5]` sequence | `[]` y `[5]` |
| Todos / All | `[3, 0, 3, 1]` | `[0, 1, 3, 3]` |
| Todos, si es representable / All, if representable | Entrada ausente / Absent input | Indicador de fallo, distinto del vacío / Failure indicator, distinct from empty |

---

## ✅ Criterios de aceptación / Acceptance Criteria

- [ ] **ES:** `counting_sort` es estable (recorre de fin a inicio al colocar elementos en la salida).  
      **EN:** `counting_sort` is stable (traverses back-to-front when placing elements in output).
- [ ] **ES:** La revisión comprueba la estabilidad del conteo y de cada pasada LSD; los enteros iguales por sí solos no hacen visible su orden relativo.
      **EN:** Review checks stability of counting and each LSD pass; equal integers alone do not reveal their relative order.
- [ ] **ES:** `radix_sort` opera dígito a dígito de forma LSD (Least Significant Digit).  
      **EN:** `radix_sort` operates digit-by-digit in LSD (Least Significant Digit) fashion.
- [ ] **ES:** `bucket_sort` usa la distribución de referencia y ordena cada cubeta manualmente; `shell_sort` usa las brechas por mitades.
      **EN:** `bucket_sort` uses the reference distribution and sorts each bucket manually; `shell_sort` uses halving gaps.
- [ ] **ES:** La revisión de código y el README explican los costes de peor
      caso de las referencias con las hipótesis de representación; una salida
      correcta o el tiempo de una ejecución no demuestran la cota.
      **EN:** Code review and the README explain the references' worst-case
      costs with their representation assumptions; correct output or one
      execution's timing does not prove the bound.
- [ ] **ES:** Entradas nulas devuelven el indicador de fallo compatible con el lenguaje/API (por ejemplo, `-1` cuando el tipo lo permite), sin excepciones.
    **EN:** Null inputs return a language/API-compatible failure indicator (for example, `-1` when the type permits it), without exceptions.
- [ ] **ES:** El proyecto separa `src/` de `test/` y usa el framework de pruebas del lenguaje.  
      **EN:** The project separates `src/` from `test/` and uses the language's test framework.

---

## 📂 Ubicación esperada / Expected Location

```text
programming_languages/
└── {language}/
    └── core/
        └── algorithms/
            └── distributed_sort/
                ├── src/
                │   └── distributed_sort.ext
                └── test/
                    ├── distributed_sort_test.ext
                    └── run_tests.ext
```

---

## 📚 Referencias / References

| Fuente / Source | Aporte / Contribution |
|---|---|
| Cormen, Leiserson, Rivest & Stein, [*Introduction to Algorithms*, 4.ª ed., cap. 8](https://penguinrandomhousehighereducation.com/book/?isbn=9780262046305), MIT Press, 2022 | Counting, Radix y Bucket; modelos y análisis de ordenamientos / Counting, Radix, and Bucket; sorting models and analysis |
| Pat Morin, [*Open Data Structures*, §11.2](https://opendatastructures.org/ods-java/11_2_Counting_Sort_Radix_So.html), Athabasca University Press, 2013 | Counting y Radix: explicación y análisis con ejemplos en Java; sus parámetros pueden diferir de esta referencia / Counting and Radix: explanation and analysis with Java examples; parameters may differ from this reference |
| NIST: [Counting sort](https://xlinux.nist.gov/dads/HTML/countingsort.html) y / and [Radix sort](https://xlinux.nist.gov/dads/HTML/radixsort.html) | Conteo y pasadas estables / Counting and stable passes |
| [NIST: Bucket sort](https://xlinux.nist.gov/dads/HTML/bucketsort.html) | Distribución y concatenación / Distribution and concatenation |
| [NIST: Shell sort](https://xlinux.nist.gov/dads/HTML/shellsort.html) | Brechas e inserción / Gaps and insertion |
| Sedgewick & Wayne, [*Algorithms*, 4.ª ed., §2.1: Elementary Sorts](https://algs4.cs.princeton.edu/21elementary/) | Explicación y análisis de Shell con otra secuencia de brechas; ejemplos en Java / Explanation and analysis of Shell with another gap sequence; Java examples |
| [Guía de implementación / Implementation guide](../../implementations/09_Distributed_Sort.md) | Variantes y adaptaciones / Variants and adaptations |

## ▶️ Siguiente / Next

👉 Sigue con [`10_Searching.md`](10_Searching.md) — Algoritmos de búsqueda (Linear, Binary, Jump, Interpolation).  
👉 Continue with [`10_Searching.md`](10_Searching.md) — Searching algorithms (Linear, Binary, Jump, Interpolation).

---

*[← Volver a Algoritmos Puros](README.md) | [↑ Inicio](../../index.md)*
