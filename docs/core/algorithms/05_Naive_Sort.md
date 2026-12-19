---
layout: default
title: 05 — Naive Sort
description: Quinta especificación / Fifth specification — Ordenamiento elemental O(n²) sobre secuencias indexables e indicadores de fallo
nav_order: 1
parent: Algoritmos Puros / Algorithms Pure
grand_parent: Core
---

# 🚀 05 — Naive Sort

> [← Volver a 04_Numbers](../foundations/04_Numbers.md)  
> [↑ Volver a inicio / Back to home](../../index.md)

---

## 🎯 Objetivo / Objective

| Español | English |
|---------|---------|
| Implementar los tres algoritmos elementales de ordenamiento ($O(n^2)$): **Selection Sort**, **Bubble Sort** e **Insertion Sort**, trabajando directamente sobre la **secuencia indexable** de entrada y utilizando comparaciones e intercambios paso a paso sin bibliotecas de ordenamiento del sistema ni estructuras auxiliares complejas. | Implement the three elementary sorting algorithms ($O(n^2)$): **Selection Sort**, **Bubble Sort**, and **Insertion Sort**, working directly over the **input indexable sequence** and using step-by-step comparisons and swaps without system sorting libraries or complex auxiliary structures. |

---

## 🧭 Cómo leer este módulo / How to read this module

> **ES:** Después de [Numbers](../foundations/04_Numbers.md), usa las trazas
> para comparar cómo crece el orden en cada algoritmo. La especificación, los
> casos y los criterios definen lo requerido; la
> [guía de implementación](../../implementations/05_Naive_Sort.md) presenta
> alternativas según la representación. La
> [auditoría 05](../../audits/05_Audited_Naive_Sort.md) registra el pase realizado.
>
> **EN:** After [Numbers](../foundations/04_Numbers.md), use the traces to
> compare how each algorithm builds order. The specification, cases, and
> criteria define the requirements; the
> [implementation guide](../../implementations/05_Naive_Sort.md) presents
> alternatives by representation. [Audit 05](../../audits/05_Audited_Naive_Sort.md)
> records the completed review.

---

## 🧠 Fundamento teórico y modelo conceptual / Theoretical foundation and conceptual model

**ES:** Ordenar produce una secuencia no decreciente y conserva todos los
valores y sus repeticiones. Los tres métodos comparan valores, pero mantienen
distintas zonas resueltas. En las trazas, `|` separa la zona descrita de la
pendiente; es una anotación, no un elemento de la secuencia.

**EN:** Sorting produces a nondecreasing sequence while preserving every
value and duplicate. All three methods compare values but maintain different
resolved regions. In the traces, `|` separates the described region from the
pending one; it is an annotation, not a sequence element.

### Selección: escoger el mínimo / Selection: choose the minimum

**ES:** La invariante es que el prefijo contiene, en orden, los valores más
pequeños ya elegidos. Cada pasada busca el menor elemento pendiente y lo
intercambia con la primera posición libre. Así aumenta el prefijo en una
posición sin alterar sus valores anteriores:

**EN:** The invariant is that the prefix holds, in order, the smallest
values already chosen. Each pass finds the smallest pending element and
swaps it into the first free position. The prefix grows by one without
changing earlier prefix values:

```text
prefijo / prefix | pendiente / pending
           []    | [3, 1, 2]   min = 1
           [1]   | [3, 2]      min = 2
           [1, 2] | [3]        -> [1, 2, 3]
```

**ES:** Se comparan todos los valores pendientes aunque ya estén ordenados.
Con `n` valores hay `(n - 1) + ... + 1 = n(n - 1)/2` comparaciones; el
pseudocódigo hace como máximo un intercambio por pasada.

**EN:** Every pending value is compared even if already sorted. For `n`
values there are `(n - 1) + ... + 1 = n(n - 1)/2` comparisons; the
pseudocode makes at most one swap per pass.

### Burbuja: mover el mayor pendiente / Bubble: move the pending maximum

**ES:** Al comparar vecinos fuera de orden, el mayor de cada par avanza a la
derecha. Al terminar una pasada, el máximo pendiente ocupa el extremo derecho
de su zona; el sufijo fijado ya está ordenado.

**EN:** Swapping neighbouring values that are out of order moves the larger
of each pair right. At the end of a pass, the pending maximum occupies the
right edge of its region; the fixed suffix is already ordered.

```text
[3, 1, 2]    3 > 1: swap -> [1, 3, 2]
[1, 3, 2]    3 > 2: swap -> [1, 2 | 3]
[1, 2 | 3]   1 <= 2: no swap -> stop / terminar
```

**ES:** La bandera registra si hubo algún intercambio. En una pasada sin
cambios, los pares examinados ya están ordenados y el sufijo también, así
que se puede terminar. Los límites de las pasadas disminuyen hasta acabar.

**EN:** The flag records whether any swap occurred. In a pass with no
changes, examined pairs and the fixed suffix are already ordered, so the
algorithm can stop. Pass boundaries shrink until completion.

### Inserción: abrir un hueco / Insertion: open a gap

**ES:** El prefijo empieza con un elemento y permanece ordenado. Para insertar
la siguiente clave se guarda su valor y se desplazan a la derecha los
elementos mayores del prefijo:

**EN:** The prefix starts with one element and remains sorted. To insert the
next key, save its value and shift larger prefix elements to the right:

```text
[3 | 1, 2]   key = 1: desplazar 3 / shift 3 -> [1, 3 | 2]
[1, 3 | 2]   key = 2: desplazar 3 / shift 3 -> [1, 2, 3 |]
```

**ES:** La clave guardada ocupa el hueco y el prefijo crece en uno. Durante
un desplazamiento puede haber una copia temporal de un valor en el array:
el hueco lógico no se cuenta como elemento y la clave guardada completa el
estado. Cada búsqueda hacia la izquierda termina al llegar al inicio o a un
valor `<= key`.

**EN:** The saved key fills the gap and the prefix grows by one. During a
shift the array may temporarily contain a copied value: the logical gap is
not counted as an element and the saved key completes the state. Each
leftward scan stops at the start or at a value `<= key`.

### Coste y estabilidad / Cost and stability

**ES:** Con acceso, comparación e intercambio de coste constante, selección
cuesta `O(n²)` incluso para entrada ordenada; burbuja e inserción cuestan
`O(n²)` en el peor caso y `O(n)` con entrada ya ordenada. Los esquemas
mutables usan `O(1)` espacio auxiliar, sin contar una copia opcional. En otras
representaciones hay que contar recorridos, reconstrucciones y pila reales.

**EN:** With constant-cost access, comparisons, and swaps, selection costs
`O(n²)` even on sorted input; bubble and insertion cost `O(n²)` in the worst
case and `O(n)` on sorted input. The mutable sketches use `O(1)` auxiliary
space, excluding an optional copy. Other representations must account for
actual traversals, reconstruction, and stack use.

**ES:** Si dos elementos tienen igual clave, un ordenamiento es **estable**
cuando conserva su orden relativo. En los esquemas mostrados, burbuja no
intercambia iguales e inserción no los desplaza; selección puede intercambiarlos
indirectamente. Con enteros idénticos no se observa esa diferencia, y esta
explicación no añade un caso ni un requisito de estabilidad.

**EN:** When two elements have equal keys, a sort is **stable** if it retains
their relative order. In the shown sketches, bubble does not swap equals and
insertion does not shift them; selection may swap them indirectly. Identical
integers hide that difference, and this explanation adds no test case or
stability requirement.

---

## 📝 Especificación / Specification

### 📋 Enunciado / Problem Statement

| Español | English |
|---|---|
| Crear un proyecto `naive_sort` con un módulo que contenga las funciones `selection_sort(arr)`, `bubble_sort(arr)` e `insertion_sort(arr)`. Cada función recibe una **secuencia indexable de enteros** (ver [`04_Numbers.md`](../foundations/04_Numbers.md)) y devuelve la secuencia ordenada de menor a mayor (de forma in-place o retornando una copia ordenada según el paradigma del lenguaje); su representación es libre y se declara en el README. Si la entrada es nula o inválida, devuelve el indicador de fallo definido por el lenguaje o la API (`-1`, `null` u otra representación equivalente, **sin** `Option`/`Result`: llegan en la Fase 4); si está vacía, devuelve la misma secuencia vacía. No lanza excepciones. | Create a `naive_sort` project with a module containing `selection_sort(arr)`, `bubble_sort(arr)`, and `insertion_sort(arr)`. Each function takes an **indexable sequence of integers** (see [`04_Numbers.md`](../foundations/04_Numbers.md)) and returns it sorted in ascending order (in-place or returning a sorted copy depending on the language paradigm); its representation is free and is declared in the README. If the input is null or invalid, it returns the failure indicator defined by the language or API (`-1`, `null` or another equivalent representation, **without** `Option`/`Result`: they arrive in Phase 4); if empty, it returns the same empty sequence. It does not throw exceptions. |

### Implementaciones esperadas

| Algoritmo | Estrategia | Complejidad temporal | Mutación / Mutation |
| ----------- | ------------ | --------------------- | :--------: |
| `selection_sort(arr)` | Encuentra iterativamente el mínimo del resto no ordenado y lo ubica al inicio | $O(n^2)$ siempre | ✅ in-place<br>✅ copia / copy |
| `bubble_sort(arr)` | Compara e intercambia adyacentes; optimizado con bandera si no hay swaps | $O(n^2)$ peor/promedio, $O(n)$ mejor | ✅ in-place<br>✅ copia / copy |
| `insertion_sort(arr)` | Construye la sub-secuencia ordenada insertando cada elemento en su posición | $O(n^2)$ peor/promedio, $O(n)$ mejor | ✅ in-place<br>✅ copia / copy |

> **ES:** Las dos formas son válidas y se marcan igual: ordenar la secuencia recibida (in-place) o devolver una copia ordenada. La columna no premia una sobre otra; lo que se verifica es que la elegida esté **declarada en el README** del lenguaje.
>
> **EN:** Both forms are valid and are marked the same: sorting the received sequence (in-place) or returning a sorted copy. The column does not favour one over the other; what is verified is that the chosen one is **declared in the language's README**.

> **ES:** Columna corregida el **2026-10-17** al abrir la auditoría 05: antes las tres filas decían sólo `✅`, contra el enunciado («in-place **o** retornando una copia ordenada según el paradigma») y contra las familias cuyo tipo de secuencia es inmutable. El histórico queda aquí porque los pases ya cerrados no se reescriben.
>
> **EN:** Column corrected on **2026-10-17** when audit 05 opened: the three rows previously said only `✅`, against the statement ("in-place **or** returning a sorted copy depending on the language paradigm") and against the families whose sequence type is immutable. The history stays here because closed passes are not rewritten.

### Pseudocódigo / Pseudocode

```pseudocode
container naive_sort
    .- selection_sort(arr)
        if arr is null or invalid
            return failure_indicator       # representación de fallo del lenguaje
        n = size(arr)
        if n <= 1
            return arr
        for i = 0 to n - 2
            min_idx = i
            for j = i + 1 to n - 1
                if arr[j] < arr[min_idx]
                    min_idx = j
            if min_idx != i
                swap(arr, i, min_idx)
        return arr

    .- bubble_sort(arr)
        if arr is null or invalid
            return failure_indicator
        n = size(arr)
        if n <= 1
            return arr
        for i = 0 to n - 2
            swapped = false
            for j = 0 to n - 2 - i
                if arr[j] > arr[j + 1]
                    swap(arr, j, j + 1)
                    swapped = true
            if not swapped
                break
        return arr

    .- insertion_sort(arr)
        if arr is null or invalid
            return failure_indicator
        n = size(arr)
        if n <= 1
            return arr
        for i = 1 to n - 1
            key = arr[i]
            j = i - 1
            while j >= 0 and arr[j] > key
                arr[j + 1] = arr[j]
                j = j - 1
            arr[j + 1] = key
        return arr
end container
```

## 🧪 Casos de prueba / Test Cases

**ES:** Las pruebas unitarias deben validar los siguientes casos para cada uno de los tres algoritmos.
**EN:** Unit tests must validate the following cases for each of the three algorithms.

| Caso / Case | Entrada / Input | Salida esperada / Expected output |
| ------ | --------- | ---------------- |
| Secuencia estándar desordenada<br>Standard unordered sequence | `[5, 2, 9, 1, 5, 6]` | `[1, 2, 5, 5, 6, 9]` |
| Secuencia ya ordenada<br>Already sorted sequence | `[1, 2, 3, 4, 5]` | `[1, 2, 3, 4, 5]` |
| Secuencia en orden inverso<br>Reverse-ordered sequence | `[5, 4, 3, 2, 1]` | `[1, 2, 3, 4, 5]` |
| Elementos idénticos<br>Identical elements | `[7, 7, 7, 7]` | `[7, 7, 7, 7]` |
| Con números negativos<br>With negative numbers | `[3, -1, 4, -5, 0]` | `[-5, -1, 0, 3, 4]` |
| Un solo elemento<br>Single element | `[42]` | `[42]` |
| Secuencia vacía<br>Empty sequence | `[]` | `[]` |

> **ES:** Si el lenguaje/API puede representar una entrada nula o inválida, añade un caso controlado que compruebe el indicador de fallo correspondiente. No es una prueba para provocar una excepción: el contrato exige devolver el indicador y continuar con el runner. Si el tipo de la secuencia no admite un valor ausente, documenta la representación equivalente y conserva el resto de casos.
> **EN:** If the language/API can represent a null or invalid input, add a controlled case that checks the corresponding failure indicator. This is not an exception-triggering test: the contract requires returning the indicator and continuing through the runner. If the sequence type admits no absent value, document the equivalent representation and keep the remaining cases.

---

## ✅ Criterios de aceptación / Acceptance Criteria

- [ ] **ES:** Se implementan los tres algoritmos (`selection_sort`, `bubble_sort`, `insertion_sort`) sin invocar bibliotecas nativas de sort.  
      **EN:** All three algorithms (`selection_sort`, `bubble_sort`, `insertion_sort`) are implemented without invoking native sort libraries.
- [ ] **ES:** `bubble_sort` incluye la optimización de salida temprana con bandera de intercambio (`swapped`).  
      **EN:** `bubble_sort` includes the early-exit optimization with a swap flag (`swapped`).
- [ ] **ES:** Casos inválidos/nulos retornan el indicador de fallo del lenguaje o de la API (`-1`, `null`, un centinela o equivalente) sin lanzar excepciones y **sin** `Option`/`Maybe`/`Result`, que llegan en la Fase 4.
      **EN:** Invalid/null cases return the language or API failure indicator (`-1`, `null`, a sentinel or equivalent) without throwing exceptions and **without** `Option`/`Maybe`/`Result`, which arrive in Phase 4.
- [ ] **ES:** El proyecto separa el código fuente (`src/`) de las pruebas (`test/`).  
      **EN:** The project separates source code (`src/`) from tests (`test/`).

> **ES:** En esta fase los casos inválidos son entradas controladas del contrato y no errores inesperados. Las excepciones y validaciones idiomáticas se introducen posteriormente en `core/text`; más adelante se formalizan retornos `Option`/`Result` en la fase de abstracción y persistencia.
> **EN:** In this phase, invalid cases are controlled contract inputs, not unexpected errors. Idiomatic exceptions and validation are introduced later in `core/text`; `Option`/`Result` returns are formalized afterward in the abstraction and persistence phase.

> **ES:** Criterio corregido el **2026-10-17** al abrir la auditoría 05: la versión anterior del criterio admitía un `Option/Maybe` vacío o un `Result` de error, contra el enunciado y esta misma nota de fase. El histórico queda aquí porque los pases ya cerrados no se reescriben.
>
> **EN:** Criterion corrected on **2026-10-17** when audit 05 opened: the previous wording allowed an empty `Option/Maybe` or an error `Result`, contradicting the statement and this phase note. The history stays here because closed passes are not rewritten.

---

## 📂 Ubicación esperada / Expected Location

```text
programming_languages/
└── {language}/
    └── core/
        └── algorithms/
            └── naive_sort/
                ├── src/
                │   └── naive_sort.ext
                └── test/
                    ├── naive_sort_test.ext
                    └── run_tests.ext
```

---

## 📚 Referencias / References

| Fuente / Source | Aporte / Contribution |
|---|---|
| Cormen, Leiserson, Rivest & Stein, [*Introduction to Algorithms*, 4.ª ed., caps. 2–3](https://penguinrandomhousehighereducation.com/book/?isbn=9780262046305), MIT Press, 2022 | Inserción y fundamentos del análisis asintótico / Insertion sort and asymptotic analysis foundations |
| Sedgewick & Wayne, [*Algorithms*, 4.ª ed., §2.1: Elementary Sorts](https://algs4.cs.princeton.edu/21elementary/) | Selección, inserción y modelos de coste, con ejemplos en Java / Selection, insertion, and cost models, with Java examples |
| [NIST: Bubble sort](https://xlinux.nist.gov/dads/HTML/bubblesort.html) | Definición y análisis general de burbuja; sus variantes pueden terminar antes / Bubble sort definition and general analysis; its variants may stop early |
| [Numbers](../foundations/04_Numbers.md) | Secuencia indexable y razonamiento por pasos / Indexable sequence and stepwise reasoning |
| [Guía de implementación / Implementation guide](../../implementations/05_Naive_Sort.md) | Representaciones, variantes y costes / Representations, variants, and costs |
| [Auditoría 05 / Audit 05](../../audits/05_Audited_Naive_Sort.md) | Alcance y resultados registrados / Recorded scope and results |

## ▶️ Siguiente / Next

👉 Sigue con [`06_Data_Structures_Basics.md`](06_Data_Structures_Basics.md) — Node, listas enlazadas, pilas y colas.
👉 Continue with [`06_Data_Structures_Basics.md`](06_Data_Structures_Basics.md) — Node, linked lists, stacks and queues.

---

*[← Volver a Algoritmos Puros](README.md) | [↑ Inicio](../../index.md)*
