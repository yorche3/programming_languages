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

> **ES:** Esta página fija **qué** se exige. Para el **cómo** y el **porqué** de cada familia de lenguajes (in-place o copia, bandera de corte, indicador de fallo), la guía del módulo: [`implementations/05_Naive_Sort.md`](../../implementations/05_Naive_Sort.md). Para **qué** se verificó en los 50 lenguajes, su registro de auditoría: [`05_Audited_Naive_Sort.md`](../../audits/05_Audited_Naive_Sort.md).
>
> **EN:** This page fixes **what** is required. For the **how** and the **why** of each language family (in-place or copy, early-exit flag, failure indicator), see the module guide: [`implementations/05_Naive_Sort.md`](../../implementations/05_Naive_Sort.md). For **what** was verified across the 50 languages, its audit record: [`05_Audited_Naive_Sort.md`](../../audits/05_Audited_Naive_Sort.md).

---

## 🧠 Fundamento / Foundations

**ES:** Ordenar significa obtener una secuencia no decreciente conservando todos
los valores, incluidas sus repeticiones. Estos algoritmos construyen ese orden
mediante comparaciones locales:

- **Selección:** busca el mínimo de la parte pendiente y lo coloca al final del
  prefijo ya ordenado. Cada pasada fija una posición; revisar el resto exige
  una suma de recorridos de tamaño decreciente, por eso cuesta `O(n²)`.
- **Burbuja:** intercambia vecinos fuera de orden. Una pasada lleva el máximo
  pendiente al final; si no hay intercambios, toda la secuencia ya está ordenada.
- **Inserción:** mantiene ordenado un prefijo. Para añadir un valor desplaza
  hacia la derecha los mayores y lo inserta en el hueco; una entrada ya ordenada
  requiere solo una comparación por elemento.

Por ejemplo, inserción transforma `[3, 1, 2]` en `[1, 3, 2]` al insertar `1`,
y luego en `[1, 2, 3]` al insertar `2`. Los bucles terminan porque avanzan sus
límites; en el peor caso burbuja e inserción también hacen `O(n²)` comparaciones.
Las cotas de esta referencia suponen acceso e intercambio `O(1)`; una
representación con acceso más caro debe declarar su coste real.

**EN:** Sorting produces a nondecreasing sequence while preserving all values,
including duplicates. These algorithms build that order with local comparisons:

- **Selection:** finds the minimum of the remaining part and places it at the
  end of the sorted prefix. Each pass fixes one position; the decreasing scans
  sum to `O(n²)`.
- **Bubble:** swaps out-of-order neighbours. One pass moves the remaining
  maximum to the end; a pass without swaps means the sequence is sorted.
- **Insertion:** maintains a sorted prefix. To add a value, it shifts larger
  values right and inserts it into the gap; already sorted input needs only one
  comparison per element.

For example, insertion turns `[3, 1, 2]` into `[1, 3, 2]` when inserting `1`,
then into `[1, 2, 3]` when inserting `2`. The loops terminate as their bounds
advance; bubble and insertion also make `O(n²)` comparisons in the worst case.
These reference bounds assume `O(1)` access and swaps; representations with
more expensive access must state their actual costs.

---

## 📝 Especificación / Specification

### 📋 Enunciado / Problem Statement

| Español | English |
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

### Casos de prueba / Test Cases

Las pruebas unitarias deben validar los siguientes casos para cada uno de los tres algoritmos:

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

## ▶️ Siguiente / Next

👉 Sigue con [`06_Data_Structures_Basics.md`](06_Data_Structures_Basics.md) — Node, listas enlazadas, pilas y colas.
👉 Continue with [`06_Data_Structures_Basics.md`](06_Data_Structures_Basics.md) — Node, linked lists, stacks and queues.

---

*[← Volver a Algoritmos Puros](README.md) | [↑ Inicio](../../index.md)*
