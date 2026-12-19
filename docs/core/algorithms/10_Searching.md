---
layout: default
title: 10 — Searching
description: Décima especificación / Tenth specification — Búsquedas sobre secuencias indexables de enteros / Searches on indexable integer sequences
nav_order: 6
parent: Algoritmos Puros / Algorithms Pure
grand_parent: Core
---

# 🚀 10 — Searching

> [← Volver a 09_Distributed_Sort](09_Distributed_Sort.md)  
> [↑ Volver a inicio / Back to home](../../index.md)

---

## 🎯 Objetivo / Objective

| Español | English |
|---------|---------|
| Implementar algoritmos de búsqueda sobre **secuencias indexables de enteros**, incluidos negativos, y razonar sobre sus precondiciones. `linear_search` no requiere orden; **Binary**, **Jump** e **Interpolation** requieren orden ascendente. La distribución afecta al rendimiento esperado de Interpolation. La búsqueda no ordena, copia ni modifica su entrada. | Implement search algorithms over **indexable sequences of integers**, including negatives, and reason about their preconditions. `linear_search` needs no ordering; **Binary**, **Jump**, and **Interpolation** require ascending order. Distribution affects Interpolation's expected performance. Search does not sort, copy, or mutate its input. |

---

## 🧭 Cómo leer este módulo / How to read this module

**ES:** Las búsquedas trabajan sobre las secuencias estudiadas antes; las
ordenadas se preparan fuera de la función. Las trazas muestran una referencia
por algoritmo y la [guía](../../implementations/10_Searching.md) separa
alternativas algorítmicas de adaptaciones de lenguaje. El módulo está
planificado, no homologado.

**EN:** Searches work on sequences studied earlier; sorted inputs are prepared
outside the function. The traces show one reference per algorithm, and the
[guide](../../implementations/10_Searching.md) separates algorithmic alternatives
from language adaptations. The module is planned, not homologated.

## 🧠 Fundamento teórico y modelo conceptual / Theoretical foundation and conceptual model

**ES:** Buscar devuelve un índice base cero cuyo valor coincide con el objetivo,
o un indicador de fallo si no se encuentra. Si hay duplicados, basta cualquier
índice coincidente; la referencia lineal encuentra el primero. El indicador no
es una posición válida. Se distinguen ausencia y secuencia vacía, aunque ambas
produzcan fallo de búsqueda.

**EN:** Searching returns a zero-based index whose value equals the target,
or a failure indicator if none is found. With duplicates, any matching index
suffices; the linear reference finds the first. The indicator is not a valid
position. Absence and an empty sequence are distinct, though both yield search
failure.

### Lineal: examinar en orden / Linear: examine in order

```text
array  [7, 3, 9, 3]     target = 3
index   0  1  2  3
        |  |
        7  3
        |  +-- 3 = 3: encontrado / found -> 1
        +----- 7 != 3: continuar / continue
```

**ES:** No se necesita orden: se avanza hasta hallar la primera coincidencia
o llegar al final. No se intercambian ni modifican valores. Si se busca `8`,
se revisan los cuatro y se devuelve fallo. En el peor caso se examinan `n`
valores: `Θ(n)` tiempo y `O(1)` espacio auxiliar en la referencia iterativa.

**EN:** No ordering is needed: advance until the first match or the end.
Values are neither swapped nor modified. Searching for `8` checks all four
and returns failure. In the worst case, `n` values are examined: `Θ(n)` time
and `O(1)` auxiliary space in the iterative reference.

### Binaria: descartar una mitad / Binary: discard a half

```text
array   [2, 5, 8, 12, 16, 23, 38]     target = 23
index    0  1  2   3   4   5   6

                    [0..6]
                 mid = 3: 12
                /           \
       target < 12         target > 12
          [0..2]              [4..6]
                         mid = 5: 23
                         encontrado / found

[0..6]: 12 < 23 -> descartar / discard [0..3]
[4..6]: 23 = 23 -> índice / index 5
```

**ES:** En una secuencia ascendente, si el centro es menor que el objetivo,
se descartan el centro y las posiciones anteriores; si es mayor, se descartan
el centro y las posteriores. El árbol dibuja **decisiones posibles**, no una
estructura construida: para `23` solo se sigue la rama derecha. La secuencia
permanece intacta.

Como en un árbol binario o un heap, cada nivel representa una elección entre
ramas; al reducir el intervalo a la mitad, el número de niveles crece como
`log₂ n`. Para `n >= 1`, la referencia hace como máximo
`floor(log₂ n) + 1` inspecciones de elementos; el peor caso es `Θ(log n)`
para `n >= 2`. Si la altura se mide en aristas, hay una arista menos que
niveles en una ruta. **Un heap no es una secuencia totalmente ordenada**:
su relación padre-hijos no basta para aplicar esta búsqueda por índices.

**EN:** In ascending input, if the middle is smaller than the target, no
earlier position or the middle can contain it; if larger, discard the middle
and later positions. The tree shows **possible decisions**, not a constructed
structure: for `23` only the right branch is followed. The sequence stays
unchanged.

As in a binary tree or heap, each level represents a choice between branches;
halving the interval makes the number of levels grow as `log₂ n`. For
`n >= 1`, the reference makes at most `floor(log₂ n) + 1` element probes;
worst-case time is `Θ(log n)` for `n >= 2`. If height is measured in edges,
a path has one fewer edge than levels. **A heap is not a fully sorted
sequence**: its parent-child relationship alone does not permit this
index-based search.

### Jump: localizar un bloque / Jump: locate a block

```text
array  [1, 3, 5, 7, 9, 11, 13, 15, 17]    target = 15
index   0  1  2  3  4   5   6   7   8
       [ 1  3  5] [7  9 11] [13 15 17]
               ^          ^          ^
             5 < 15    11 < 15    17 >= 15
                                   |
                              13 != 15 -> 15 = 15
                              índice / index 7
```

**ES:** Con `n = 9`, cada bloque tiene `m = floor(sqrt(9)) = 3` elementos.
Se revisan los extremos y se descartan los bloques que terminan antes del
objetivo; después se recorre el bloque candidato sin modificarlo. Para
visualizar la elección de `m`, imaginemos los bloques como filas:

```text
             3 elementos por fila / elements per row
             1   3   5   -> extremo / endpoint
3 filas /    7   9  11   -> extremo / endpoint
3 rows      13  15  17   -> extremo / endpoint
             ^   ^
             búsqueda dentro de la fila / search within the row
```

La matriz es solo una analogía: no se construye. Con bloques de `m` elementos
hay hasta `ceil(n / m)` extremos y `m` revisiones en el bloque. Para equilibrar
ambos recorridos, `n / m ≈ m`, de donde `m ≈ sqrt(n)`: alrededor de la misma
cantidad de filas que de elementos por fila. Esta elección minimiza el modelo
aproximado `n / m + m` y es óptima asintóticamente para bloques uniformes,
no para cualquier modelo de costes. La referencia usa `floor(sqrt(n))`;
con `n > 0`, `m >= 1`, y si `n` no es cuadrado perfecto el último bloque
puede ser parcial. El peor caso es `Θ(sqrt(n))`.

**EN:** With `n = 9`, each block has `m = floor(sqrt(9)) = 3` elements.
Check the endpoints and discard blocks ending below the target; then scan
the candidate block without modifying it. To visualize the choice of `m`,
imagine the blocks as rows in the diagram above.

The matrix is only an analogy: it is not constructed. With blocks of `m`
elements, there are up to `ceil(n / m)` endpoints and `m` checks in the
block. Balancing the two scans gives `n / m ≈ m`, hence `m ≈ sqrt(n)`:
approximately as many rows as elements per row. This minimizes the approximate
model `n / m + m` and is asymptotically optimal for uniform blocks, not for
every cost model. The reference uses `floor(sqrt(n))`; for `n > 0`, `m >= 1`,
and when `n` is not a perfect square the last block may be partial.
Worst-case time is `Θ(sqrt(n))`.

### Interpolación: estimar la posición / Interpolation: estimate position

```text
array  [10, 20, 30, 40, 50]    target = 40
index    0   1   2   3   4
        low         pos  high

pos = 0 + floor((40 - 10) * 4 / (50 - 10)) = 3
array[3] = 40 -> encontrado / found: 3
```

**ES:** La proporción aproxima dónde estaría el objetivo entre los valores
extremos. Se compara el valor estimado y el intervalo se reduce. Si ambos
extremos son iguales, se comprueba directamente ese valor: no se divide por
cero. La distribución uniforme bajo un modelo probabilístico apropiado
permite el coste esperado `O(log log n)`; no es una precondición de corrección.
Una distribución desigual puede hacer que se avance de uno en uno:

**EN:** The proportion estimates where the target lies between endpoint
values. Compare the estimate and shrink the interval. If both endpoints are
equal, check that value directly: never divide by zero. Uniform distribution
under a suitable probabilistic model permits expected `O(log log n)` time;
it is not a correctness precondition. Uneven data can make progress one
position at a time:

```text
array  [1, 2, 3, 4, 5, 36]    target = 5
index   0  1  2  3  4   5

low..high       pos    array[pos]    resultado / result
  0..5           0         1         1 < 5 -> low = 1
  1..5           1         2         2 < 5 -> low = 2
  2..5           2         3         3 < 5 -> low = 3
  3..5           3         4         4 < 5 -> low = 4
  4..5           4         5         encontrado / found: 4
```

**ES:** El peor caso es `Θ(n)`, aunque la secuencia esté ordenada. Con
`[7, 7, 7, 7]` y objetivo `7`, los extremos iguales se comprueban antes
de calcular la proporción y se devuelve una coincidencia sin dividir.

**EN:** Worst-case time is `Θ(n)`, even on sorted input. With `[7, 7, 7, 7]`
and target `7`, equal endpoints are checked before calculating the proportion,
returning a match without division.

### Coste de preparación y búsqueda / Preparation and search cost

**ES:** Las cotas anteriores miden **solo la búsqueda** cuando sus
precondiciones ya se cumplen. Si el llamador debe verificar el orden, copiar
u ordenar primero, el coste completo es `T_preparación + T_búsqueda`;
con `q` consultas que reutilizan la misma preparación se suma el coste de
cada una; usando la misma cota para cada búsqueda se obtiene
`O(T_preparación + q · T_búsqueda)`. Por ejemplo, ordenar primero con
Merge Sort y hacer una búsqueda binaria cuesta `O(n log n)` en total en el
peor caso, no solo `O(log n)`. No se añade automáticamente el coste de ordenar
si la secuencia ya se sabe ordenada. Para una sola consulta en datos
desordenados, un recorrido lineal puede evitar esa preparación.

Ordenar puede cambiar los índices: el resultado identifica una posición en la
secuencia ordenada, no necesariamente en la original. Pasar una secuencia
desordenada directamente a Binary, Jump o Interpolation incumple su
precondición y no garantiza un resultado correcto; esas funciones no ordenan
por su cuenta.

**EN:** The bounds above measure **search only**, assuming its preconditions
already hold. If the caller must first check ordering, copy, or sort, the
end-to-end cost is `T_preparation + T_search`; for `q` searches reusing the
same preparation, add each search's cost. With the same bound per search,
this is `O(T_preparation + q · T_search)`. For example, sorting first with
Merge Sort and then doing a binary search takes `O(n log n)` total in the
worst case, not just `O(log n)`. Sorting cost is not automatically added when
the input is already known to be sorted. For a single query over unordered
data, a linear scan can avoid preparation.

Sorting can change indices: the result identifies a position in the sorted
sequence, not necessarily in the original. Passing unordered input directly
to Binary, Jump, or Interpolation violates their precondition and does not
guarantee a correct result; those functions do not sort on their own.

**ES:** Las cotas anteriores suponen acceso, comparación y aritmética de
coste constante. Una representación con indexación costosa debe declararlo;
las variantes recursivas también contabilizan su pila.

**EN:** These bounds assume constant-cost access, comparisons, and arithmetic.
A representation with costly indexing must state that cost; recursive variants
also account for their stack.

---

## 📝 Especificación / Specification

### 📋 Enunciado / Problem Statement

| Español | English |
|---|---|
| Crear `searching` con `linear_search(arr, target)`, `binary_search(arr, target)`, `jump_search(arr, target)` e `interpolation_search(arr, target)`, sobre enteros representables incluidos negativos. Cada función devuelve un índice base 0 cuyo valor es `target`; ante duplicados puede devolver cualquier coincidencia. Si no existe, o la secuencia es nula o vacía, devuelve el indicador compatible con el lenguaje/API. Sin excepciones. | Create `searching` with `linear_search(arr, target)`, `binary_search(arr, target)`, `jump_search(arr, target)`, and `interpolation_search(arr, target)`, over representable integers including negatives. Each function returns a zero-based index whose value is `target`; with duplicates it may return any match. If absent, or the sequence is null or empty, return the language/API-compatible indicator. No exceptions. |

### Algoritmos esperados / Expected algorithms

| Algoritmo / Algorithm | Precondición / Precondition | Peor caso / Worst case | Estrategia / Strategy |
|---|---|---|---|
| `linear_search(arr, target)` | Ninguna de orden / No ordering | Θ(n) | Recorre uno a uno / Scan one by one |
| `interpolation_search(arr, target)` | Orden ascendente / Ascending order | Θ(n) | Estima con los extremos; `O(log log n)` esperado bajo hipótesis de distribución apropiadas / Estimate from endpoints; expected `O(log log n)` under suitable distribution assumptions |
| `jump_search(arr, target)` | Orden ascendente / Ascending order | Θ(sqrt(n)) | Bloques de `floor(sqrt(n))` y barrido / `floor(sqrt(n))` blocks and scan |
| `binary_search(arr, target)` | Orden ascendente / Ascending order | Θ(log n), `n >= 2` | Divide el intervalo / Divide the interval |

**ES:** La tabla y el pseudocódigo siguen el orden de implementación.
**EN:** The table and pseudocode follow the implementation order.

> **ES:** **Precondición contractual:** `binary_search`, `jump_search` e `interpolation_search` reciben secuencias ya ordenadas; no llaman a `sort()` ni a un algoritmo propio internamente. La suite debe incluir, además de secuencias literales ordenadas, un caso de composición: crear una secuencia desordenada, ordenar una **copia** con uno de los algoritmos previos (`selection_sort`, `quick_sort`, `counting_sort` u otro aplicable) y después invocar la búsqueda. La aserción debe comprobar que la búsqueda no mutó la secuencia ordenada. Las cadenas quedan fuera de este módulo (pertenecen a la Fase 2); la secuencia de entrada es numérica.
> **EN:** **Contractual precondition:** `binary_search`, `jump_search`, and `interpolation_search` receive already sorted sequences; they do not call `sort()` or an own algorithm internally. Beyond sorted literal sequences, the suite must include one composition case: create an unordered sequence, sort a **copy** with a previous algorithm (`selection_sort`, `quick_sort`, `counting_sort`, or another applicable one), and then invoke search. The assertion must verify that search did not mutate the sorted sequence. Strings are outside this module (they belong to Phase 2); the input sequence is numeric.

> **ES:** **Representación libre:** la secuencia puede ser un array, una lista, un vector, una tupla o cualquier colección indexable del lenguaje, siempre que conserve el **orden** y el **acceso por índice**. No se asume mutabilidad ni capacidad fija y no se usa la colección del lenguaje para la búsqueda en sí. Lo elegido y lo adaptado se declara en la tabla de *Adaptaciones idiomáticas* del README, según [`AGENT_Template.md`](../../AGENT_Template.md).
> **EN:** **Free representation:** the sequence may be an array, a list, a vector, a tuple or any indexable collection of the language, as long as it preserves **order** and **index access**. Neither mutability nor fixed capacity is assumed, and the language's collection is not used for the search itself. What was chosen and adapted is declared in the README's *Idiomatic adaptations* table, per [`AGENT_Template.md`](../../AGENT_Template.md).

### Variantes de implementación / Implementation variants

**ES:** La [guía complementaria](../../implementations/10_Searching.md)
compara alternativas de búsqueda y adaptaciones por representación y
paradigma. No exige implementar más versiones ni relaja las precondiciones,
el contrato o los costes indicados.

**EN:** The [companion guide](../../implementations/10_Searching.md)
compares search alternatives and adaptations by representation and paradigm.
It does not require more versions or relax the stated preconditions,
contract, or costs.

### Pseudocódigo / Pseudocode

**ES:** `-1` representa aquí un ejemplo de indicador de fallo; cada lenguaje
usa el indicador compatible con su tipo de retorno.
**EN:** `-1` is an example failure indicator here; each language uses an
indicator compatible with its return type.

```pseudocode
container searching
    .- linear_search(arr, target)
        if arr is null return -1
        for i = 0 to size(arr) - 1
            if arr[i] == target
                return i
        return -1

    .- interpolation_search(arr, target)
        if arr is null or size(arr) == 0 return -1
        low = 0
        high = size(arr) - 1
        while low <= high and target >= arr[low] and target <= arr[high]
            if arr[low] == arr[high]
                return arr[low] == target ? low : -1
            # Proporción de interpolación
            pos = low + div((target - arr[low]) * (high - low), arr[high] - arr[low])
            if arr[pos] == target
                return pos
            else if arr[pos] < target
                low = pos + 1
            else
                high = pos - 1
        return -1

    .- jump_search(arr, target)
        if arr is null or size(arr) == 0 return -1
        n = size(arr)
        block_size = floor(sqrt(n))
        prev = 0
        end = min(block_size, n)             # límite exclusivo
        while arr[end - 1] < target
            prev = end
            if prev == n return -1
            end = prev + min(block_size, n - prev)
        for i = prev to end - 1
            if arr[i] == target
                return i
        return -1

    .- binary_search(arr, target)
        if arr is null return -1
        low = 0
        high = size(arr) - 1
        while low <= high
            mid = low + div(high - low, 2)
            if arr[mid] == target
                return mid
            else if arr[mid] < target
                low = mid + 1
            else
                high = mid - 1
        return -1
end container
```

**ES:** Los productos y diferencias de interpolación son enteros matemáticos;
se implementan sin desbordamiento ni división por cero para el dominio
representable. Los límites de la secuencia y la aritmética de índices deben
mantenerse válidos también en tipos acotados.

**EN:** Interpolation products and differences are mathematical integers;
implement them without overflow or division by zero for the representable
domain. Sequence bounds and index arithmetic must also remain valid with
bounded types.

## 🧪 Casos de prueba / Test Cases

| Algoritmo | Secuencia de prueba | Target | Salida esperada |
|-----------|-----------------|:------:|:---------------:|
| `linear_search` | `[10, 50, 30, 70, 80, 20]` (desordenado) | 30 | 2 |
| `linear_search` | `[10, 50, 30, 70, 80, 20]` | 99 | -1 |
| `binary_search` | `[2, 5, 8, 12, 16, 23, 38, 56, 72, 91]` (ordenado) | 23 | 5 |
| `binary_search` | `[2, 5, 8, 12, 16, 23, 38, 56, 72, 91]` | 50 | -1 |
| `jump_search` | `[0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89]` | 55 | 10 |
| `jump_search` | `[0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89]` | 7 | -1 |
| `interpolation_search` | `[10, 20, 30, 40, 50, 60, 70, 80, 90, 100]` | 70 | 6 |
| `interpolation_search` | `[10, 20, 30, 40, 50, 60, 70, 80, 90, 100]` | 15 | -1 |
| Todos | `[]` (vacío) | 5 | -1 |
| Todos | `[42]` (un elemento) | 42 | 0 |
| Todos, si es representable / All, if representable | Entrada ausente / Absent input | 5 | Indicador de fallo / Failure indicator |
| Todos / All | `[-5, -2, 0, 3]` | -2 | 1 |
| Todos / All | `[1, 2, 2, 2, 4]` | 2 | índice válido que apunte a `2` / valid index pointing to `2` |
| `interpolation_search` | `[7, 7, 7, 7]` | 7 | índice válido / valid index |
| `interpolation_search` | `[7, 7, 7, 7]` | 6 | indicador de fallo / failure indicator |
| `interpolation_search` | `[1, 2, 3, 1000000]` | 3 | 2 |
| Composición | Copia de `[10, 50, 30, 70, 80, 20]`, ordenada previamente con un sort propio | 70 | Índice de `70`; la búsqueda conserva la secuencia ordenada |
| No mutación / No mutation | Cualquier caso con la secuencia recibida | — | La secuencia comparada antes y después es **la misma**, elemento a elemento<br>The sequence compared before and after is **the same**, element by element |

---

## ✅ Criterios de aceptación / Acceptance Criteria

- [ ] **ES:** Se implementan los cuatro algoritmos respetando sus fórmulas de salto y cálculo de índice.  
      **EN:** All four algorithms are implemented respecting their jumping formulas and index calculations.
- [ ] **ES:** Cuando el elemento no existe o la entrada es inválida, se devuelve el indicador de fallo compatible con el lenguaje/API (por ejemplo, `-1` cuando el índice lo permite), sin excepciones.
    **EN:** When the element does not exist or input is invalid, a language/API-compatible failure indicator is returned (for example, `-1` when the index type permits it), without exceptions.
- [ ] **ES:** `binary_search` evita el desbordamiento de enteros calculando el punto medio con `low + div(high - low, 2)`.  
      **EN:** `binary_search` prevents integer overflow calculating the midpoint with `low + div(high - low, 2)`.
- [ ] **ES:** Interpolación evita dividir por cero con extremos iguales y evita desbordamientos en el cálculo de la posición.
      **EN:** Interpolation avoids division by zero for equal endpoints and overflow when computing the position.
- [ ] **ES:** Las pruebas muestran al menos una composición explícita con un ordenamiento anterior; ninguna función de búsqueda ordena o muta la secuencia recibida.
    **EN:** Tests show at least one explicit composition with a preceding sort; no search function sorts or mutates the received sequence.
- [ ] **ES:** La representación elegida para la secuencia es la idiomática del lenguaje y está declarada en el README, junto con las operaciones que se hayan adaptado.
      **EN:** The representation chosen for the sequence is the language's idiomatic one and is declared in the README, together with any adapted operations.
- [ ] **ES:** El proyecto separa el código fuente (`src/`) de las pruebas (`test/`).  
      **EN:** The project separates source code (`src/`) from tests (`test/`).

---

## 📂 Ubicación esperada / Expected Location

```text
programming_languages/
└── {language}/
    └── core/
        └── algorithms/
            └── searching/
                ├── src/
                │   └── searching.ext
                └── test/
                    ├── searching_test.ext
                    └── run_tests.ext
```

---

## 📚 Referencias / References

| Fuente / Source | Aporte / Contribution |
|---|---|
| Cormen, Leiserson, Rivest & Stein, [*Introduction to Algorithms*, 4.ª ed., caps. 2–3](https://penguinrandomhousehighereducation.com/book/?isbn=9780262046305), MIT Press, 2022 | Fundamentos de búsqueda y análisis asintótico; no cubre aquí todas las variantes / Search foundations and asymptotic analysis; not all variants are covered here |
| [NIST: Linear search](https://xlinux.nist.gov/dads/HTML/linearSearch.html) | Recorrido secuencial / Sequential scan |
| [NIST: Binary search](https://xlinux.nist.gov/dads/HTML/binarySearch.html) | División del intervalo / Interval division |
| [NIST: Jump search](https://xlinux.nist.gov/dads/HTML/jumpsearch.html) | Saltos y búsqueda por bloque / Jumps and block search |
| [NIST: Interpolation search](https://xlinux.nist.gov/dads/HTML/interpolationSearch.html) | Estimación y coste esperado / Estimate and expected cost |
| Ben Shneiderman, [*Jump Searching: A Fast Sequential Search Technique*](https://www.cs.umd.edu/~ben/papers/Shneiderman1978Jump.pdf), 1978 | Análisis de saltos y variantes según el modelo de coste / Analysis of jumps and variants under different cost models |
| Yehoshua Perl, Alon Itai & Haim Avni, [*Interpolation Search—A Log Log N Search*](https://doi.org/10.1145/359545.359557), 1978 | Análisis esperado bajo hipótesis de distribución; acceso al texto puede estar restringido / Expected analysis under distribution assumptions; full text may require access |
| [Guía de implementación / Implementation guide](../../implementations/10_Searching.md) | Variantes y adaptaciones / Variants and adaptations |

## ▶️ Siguiente / Next

👉 Concluye la Fase 1. Continúa con [Fase 2 — Procesamiento Contiguo](../text/README.md).  
👉 Completes Phase 1. Continue with [Phase 2 — Contiguous Processing](../text/README.md).

---

*[← Volver a Algoritmos Puros](README.md) | [↑ Inicio](../../index.md)*
