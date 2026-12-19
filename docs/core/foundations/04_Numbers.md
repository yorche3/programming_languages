---
layout: default
title: 04 — Numbers
description: Cuarta especificación / Fourth specification — Algoritmos numéricos (suma, factorial, Fibonacci, MCD, MCM) en 3 enfoques
nav_order: 4
parent: Fundamentos / Foundations
grand_parent: Core
---

# 🚀 04 — Numbers

> [← Volver a 03_Unit_Test_Calculator](03_Unit_Test_Calculator.md)  
> [↑ Volver a inicio / Back to home](../../index.md)

---

## 🎯 Objetivo / Objective

| Español | English |
|---------|---------|
| Explorar la optimización de código implementando algoritmos numéricos clásicos (suma de primeros n números, factorial, Fibonacci, máximo común divisor, mínimo común múltiplo) en tres enfoques progresivos: recursión directa, recursión con acumulador (tail-call) e iterativo, comprendiendo las ventajas de cada uno en términos de legibilidad, eficiencia y uso de memoria. | Explore code optimization by implementing classic numerical algorithms (sum of first n numbers, factorial, Fibonacci, greatest common divisor, least common multiple) in three progressive approaches: direct recursion, accumulator recursion (tail-call), and iterative, understanding the advantages of each in terms of readability, efficiency, and memory usage. |

---

## 🧭 Cómo leer este módulo / How to read this module

> **ES:** Después de [Calculator](03_Unit_Test_Calculator.md), sigue las trazas
> del fundamento para comparar los tres enfoques; consulta la especificación,
> los casos y los criterios para conocer lo requerido. La
> [guía de implementación](../../implementations/04_Numbers.md) explica
> alternativas y costes por familia; la
> [auditoría 04](../../audits/04_Audited_Numbers.md) registra el pase realizado.
>
> **EN:** After [Calculator](03_Unit_Test_Calculator.md), follow the foundation
> traces to compare the three approaches; consult the specification, cases,
> and criteria for the requirements. The
> [implementation guide](../../implementations/04_Numbers.md) explains
> alternatives and costs by family; [audit 04](../../audits/04_Audited_Numbers.md)
> records the completed review.

---

## 🧠 Fundamento teórico y modelo conceptual / Theoretical foundation and conceptual model

### Contar y construir resultados / Counting and building results

**ES:** Los naturales permiten contar. Algunas convenciones incluyen `0` y
otras empiezan en `1`; aquí se usa `0` como caso base donde se indica. El
sucesor de un natural es otro natural; al sumar dos naturales se obtiene otro
natural. Multiplicar puede verse como sumar grupos, como en
[Calculator](03_Unit_Test_Calculator.md).

**EN:** Natural numbers let us count. Some conventions include `0`, others
start at `1`; here `0` is the base case where stated. A natural number's
successor is natural, as is the sum of two naturals. Multiplication can be
seen as adding groups, as in [Calculator](03_Unit_Test_Calculator.md).

| Idea | Ejemplo / Example | Por qué / Why |
|---|---|---|
| Suma / Sum | `1 + 2 + 3 = 6` | La suma hasta `3` añade `3` a la suma hasta `2` / The sum through `3` adds `3` to the sum through `2` |
| Factorial | `4! = 4 × 3 × 2 × 1 = 24`; `0! = 1` | Producto de los enteros positivos hasta `n`; `1` es la identidad de la multiplicación / Product of positive integers through `n`; `1` is the multiplication identity |
| Fibonacci | `0, 1, 1, 2, 3, 5, 8` | Cada término desde el tercero suma los dos anteriores / Each term from the third adds the previous two |
| MCD / GCD | `mcd(12, 8) = 4` | `4` es el mayor divisor positivo común / `4` is the greatest common positive divisor |
| MCM / LCM | `mcm(4, 6) = 12` | `12` es el menor múltiplo positivo común / `12` is the least common positive multiple |

### Una suma, tres formas / One sum, three approaches

**ES:** Para `n = 3`, las tres versiones calculan `6`. La recursión directa
guarda sumas pendientes al volver; la de cola transporta el resultado parcial;
el bucle actualiza ese mismo tipo de estado:

**EN:** For `n = 3`, all three versions compute `6`. Direct recursion keeps
additions pending on return; tail recursion carries the partial result; the
loop updates the same kind of state:

```text
_rec: sum(3) -> 3 + sum(2) -> 3 + 2 + sum(1)
      -> 3 + 2 + 1 + sum(0) -> 3 + 2 + 1 + 0 -> 6

_acc: (n, acc) = (3, 0) -> (2, 3) -> (1, 5) -> (0, 6)
_ite: (i, result)       (1, 0) -> (2, 1) -> (3, 3) -> fin/end: 6
```

**ES:** En `_acc`, `acc + sum(n)` permanece igual a `6`; cada paso suma `n`
al acumulador y reduce `n` en uno. En `_ite`, antes de cada iteración
`result` contiene la suma de `1` a `i - 1`. Al alcanzar el caso base o
terminar el bucle, ya no quedan términos por sumar.

**EN:** In `_acc`, `acc + sum(n)` stays equal to `6`; each step adds `n` to
the accumulator and decreases `n` by one. In `_ite`, before each iteration
`result` holds the sum from `1` through `i - 1`. At the base case or loop
completion, no terms remain.

### Fibonacci: trabajo repetido / Repeated work

**ES:** La recursión directa expresa la definición, pero recalcula
subproblemas. En este árbol, `fib(2)` aparece dos veces:

**EN:** Direct recursion expresses the definition, but recomputes
subproblems. In this tree, `fib(2)` appears twice:

```text
                   fib(4)
                  /      \
              fib(3)     fib(2)
              /    \      /   \
          fib(2)  fib(1) fib(1) fib(0)
          /   \
      fib(1) fib(0)
```

**ES:** La versión iterativa conserva dos términos consecutivos y avanza:
`(0, 1) -> (1, 1) -> (1, 2) -> (2, 3)`. La versión con acumulador del
pseudocódigo llega a `(1, 2)` y devuelve su suma en el caso base. Así evita
repetir subproblemas; el resultado `fib(4) = 3` no cambia.

**EN:** The iterative version retains two consecutive terms and advances:
`(0, 1) -> (1, 1) -> (1, 2) -> (2, 3)`. The pseudocode's accumulator version
reaches `(1, 2)` and returns their sum at the base case. This avoids repeating
subproblems; the result `fib(4) = 3` is unchanged.

### Euclides: conservar divisores / Euclid: preserving divisors

**ES:** Para enteros positivos, dividir `a` entre `b` da un cociente `q` y
un resto `r`: `a = q × b + r`. Un número divide a `a` y `b` exactamente
cuando divide a `b` y `r`, de modo que ambos pares tienen el mismo MCD.
El resto es menor que `b`, por lo que las sustituciones terminan en cero:

**EN:** For positive integers, dividing `a` by `b` gives a quotient `q` and
remainder `r`: `a = q × b + r`. A number divides both `a` and `b` exactly
when it divides `b` and `r`, so the pairs share their GCD. The remainder is
smaller than `b`, so repeated substitution reaches zero:

```text
(a, b)     q   r        siguiente / next
(12, 8)    1   4   ->   (8, 4)
( 8, 4)    2   0   ->   (4, 0)   =>   mcd/gcd = 4
```

**ES:** Para `4` y `6`, `mcd = 2`, de modo que
`mcm = (4 × 6) / 2 = 12`. La fórmula evita contar dos veces los factores
compartidos. Estos ejemplos usan entradas positivas y no definen una política
nueva para otros valores.

**EN:** For `4` and `6`, `gcd = 2`, so
`lcm = (4 × 6) / 2 = 12`. The formula avoids counting shared factors twice.
These examples use positive inputs and do not define a new policy for others.

### Coste y terminación / Cost and termination

**ES:** Con operaciones aritméticas y almacenamiento de coste constante,
sumar y calcular factorial toman `O(n)` pasos; Fibonacci directo toma tiempo
exponencial, mientras las versiones con acumuladores o bucle toman `O(n)`.
Euclides toma `O(log(min(a, b) + 1))` pasos para entradas positivas. La recursión
directa de suma, factorial y Fibonacci puede mantener `O(n)` marcos; una
llamada de cola solo evita ese crecimiento si el lenguaje/runtime garantiza
su optimización. Los bucles mostrados usan un número constante de variables.
Son costes del modelo, no mediciones de ejecución; enteros arbitrariamente
grandes pueden cambiar el coste de cada operación.

**EN:** Assuming constant-cost arithmetic and storage, sum and factorial take
`O(n)` steps; direct Fibonacci takes exponential time, while accumulator or
loop versions take `O(n)`. Euclid takes `O(log(min(a, b) + 1))` steps for positive
inputs. Direct recursion for sum, factorial, and Fibonacci may retain `O(n)`
frames; a tail call avoids that growth only when the language/runtime guarantees
optimization. The shown loops use a constant number of variables. These are
model costs, not runtime measurements; arbitrarily large integers can change
the cost of each operation.

---

## 📝 Especificación / Specification

### 📋 Enunciado / Problem Statement

| Español | English |
|---|---|
| Crear un proyecto `numbers` con un único archivo que implemente suma de los primeros n números, factorial, Fibonacci, máximo común divisor y mínimo común múltiplo en los enfoques aplicables: recursión directa `_rec` siempre, recursión con acumulador `_acc` si se garantiza TCO e iterativo `_ite` si hay iteración nativa, más helpers privados `_help`. Incluir suites separadas que verifiquen los casos especificados para cada enfoque aplicable. | Create a `numbers` project with a single file implementing the sum of first n numbers, factorial, Fibonacci, greatest common divisor, and least common multiple in the applicable approaches: direct recursion `_rec` always, accumulator recursion `_acc` when TCO is guaranteed, and iteration `_ite` when native iteration is available, plus private `_help` helpers. Include separate suites verifying the specified cases for each applicable approach. |

### Comparación de enfoques / Comparing approaches

| Módulo / Module | Enfoque / Approach | Características / Characteristics |
|--------|---------|-----------------|
| `recursive` | Recursión directa / Direct recursion | Mantiene trabajo pendiente en suma y factorial; Fibonacci hace dos llamadas por paso / Keeps work pending in sum and factorial; Fibonacci makes two calls per step |
| `recursive_with_accumulator` | Recursión con acumulador / Accumulator recursion | Llamadas de cola; pila constante solo con TCO garantizado / Tail calls; constant stack only with guaranteed TCO |
| `iterative` | Iterativo / Iterative | Bucles explícitos y un número constante de variables en los esquemas mostrados / Explicit loops and a constant number of variables in the shown sketches |

### Entrada / Input

Ninguna (no requiere entrada del usuario; las pruebas definen sus propios valores).
*None (no user input required; tests define their own values).*

### Salida esperada / Expected Output

**ES:** Informe ilustrativo para tres suites, no salida de una ejecución
registrada. **EN:** Illustrative report for three suites, not output from a
recorded run.

```
tests runned 33
passed 33
failed 0
```

> **ES:** La salida exacta depende del framework/biblioteca de pruebas del lenguaje, pero **todas las pruebas deben pasar** (failed = 0). La cantidad de pruebas (y qué suites se implementan) depende de las capacidades del lenguaje, no de una lista fija:
>
> - **`recursive`**: se implementa y prueba siempre (11 casos). Todo lenguaje soporta al menos recursión directa.
> - **`recursive_with_accumulator`**: se prueba (11 casos) **solo si el lenguaje ofrece TCO real/garantizado** (auto-recursión de cola optimizada por el compilador/runtime, ej. Scheme, Erlang/Elixir, Clojure `recur`, Scala `@tailrec`, F#, GHC en la práctica). Si el lenguaje **no** garantiza TCO, `_acc` puede conservarse en el código fuente como puente didáctico hacia `_ite`, pero **no se le escriben pruebas unitarias propias**. Sin TCO no se garantiza que su pila permanezca constante.
> - **`iterative`**: se prueba (11 casos) **solo si el lenguaje ofrece construcciones iterativas nativas** (bucles `for`/`while`, o combinadores equivalentes tipo `loop`/`fold`/`reduce` usados de forma explícitamente iterativa). Algunos lenguajes puramente funcionales no exponen iteración imperativa y expresan todo mediante recursión/TCO; en ese caso se omite esta suite.
>
> Combina ambos criterios de forma independiente para tu lenguaje. Ejemplos de combinaciones válidas:
> - TCO ✅ + iteración ✅ → `_rec` + `_acc` + `_ite` = 33 pruebas.
> - TCO ✅ + sin iteración nativa → `_rec` + `_acc` = 22 pruebas.
> - Sin TCO + iteración ✅ → `_rec` + `_ite` = 22 pruebas.
> - Sin TCO + sin iteración nativa → `_rec` = 11 pruebas (caso raro).
>
> Documenta en el README de tu implementación cuál combinación aplica y por qué, en vez de asumir el conteo de 33 por defecto.
>
> **EN:** The exact output depends on the language's test framework/library, but **all tests must pass** (failed = 0). The number of tests (and which suites are implemented) depends on the language's capabilities, not a fixed list:
>
> - **`recursive`**: always implemented and tested (11 cases). Every language supports at least direct recursion.
> - **`recursive_with_accumulator`**: tested (11 cases) **only if the language provides real/guaranteed TCO** (compiler/runtime-optimized self-tail-calls, e.g. Scheme, Erlang/Elixir, Clojure `recur`, Scala `@tailrec`, F#, GHC in practice). If the language does **not** guarantee TCO, `_acc` may still be kept in source code as an educational bridge toward `_ite`, but **no dedicated unit tests are written for it**. Without TCO its stack is not guaranteed to stay constant.
> - **`iterative`**: tested (11 cases) **only if the language offers native iterative constructs** (`for`/`while` loops, or equivalent combinators like `loop`/`fold`/`reduce` used in an explicitly iterative style). Some purely functional languages don't expose imperative iteration and express everything through recursion/TCO; in that case this suite is omitted.
>
> Combine both criteria independently for your language. Valid combination examples:
> - TCO ✅ + iteration ✅ → `_rec` + `_acc` + `_ite` = 33 tests.
> - TCO ✅ + no native iteration → `_rec` + `_acc` = 22 tests.
> - No TCO + iteration ✅ → `_rec` + `_ite` = 22 tests.
> - No TCO + no native iteration → `_rec` = 11 tests (rare case).
>
> Document in your implementation's README which combination applies and why, instead of assuming the default count of 33.

### 🧱 Primitiva del roadmap: la secuencia indexable / Roadmap primitive: the indexable sequence

**ES:** Una **secuencia indexable** es una colección **ordenada** de elementos a la que se accede por **índice entero**, desde `0` hasta `size - 1`. Es la estructura más básica sobre la que se apoyan los módulos siguientes: los algoritmos de ordenamiento, de búsqueda y de texto la reciben como entrada. Se introduce aquí porque los módulos posteriores la usan sin definirla.

**EN:** An **indexable sequence** is an **ordered** collection of elements accessed by **integer index**, from `0` to `size - 1`. It is the most basic structure the following modules rely on: sorting, searching and text algorithms take it as input. It is introduced here because later modules use it without defining it.

**ES:** En los ejemplos y en las pruebas la secuencia tiene índices de acceso y una **capacidad fija** (los casos literales como `[5, 2, 9]`). Eso es el **ejemplo**, no el requisito: el contrato fija las **operaciones**, no cómo se guardan los datos.

**EN:** In the examples and tests the sequence has access indices and a **fixed capacity** (literal cases such as `[5, 2, 9]`). That is the **example**, not the requirement: the contract fixes the **operations**, not how data is stored.

**ES:** La **representación es libre** y debe ser la idiomática del lenguaje: un array, una lista, un vector, una tupla, un término, una cadena indexada o un mapa ordenado son representaciones válidas. No se asume **mutabilidad** ni **capacidad fija**; si el lenguaje no las tiene, se usa su representación idiomática y se declara. El indicador de fallo es el del lenguaje, y en las Fases 1 y 3 no se usan excepciones.

**EN:** The **representation is free** and must be the language's idiomatic one: an array, a list, a vector, a tuple, a term, an indexed string or an ordered map are all valid representations. Neither **mutability** nor **fixed capacity** is assumed; if the language lacks them, its idiomatic representation is used and declared. The failure indicator is the language's own, and Phases 1 and 3 use no exceptions.

| Operación asumida / Assumed operation | Qué garantiza / What it guarantees |
|---|---|
| Acceso por índice / Index access | Leer la posición `i` con `0 <= i < size`<br>Read position `i` with `0 <= i < size` |
| Recorrido completo / Full traversal | Visitar todas las posiciones una vez, en orden<br>Visit every position once, in order |
| `size` | Número de elementos de la secuencia<br>Number of elements in the sequence |
| Copia / Copy | Obtener una secuencia independiente con los mismos elementos y orden<br>Obtain an independent sequence with the same elements and order |
| Ventana / Window | Delimitar un tramo contiguo por sus dos extremos<br>Delimit a contiguous slice by its two ends |
| Comparación elemento a elemento / Element-wise comparison | Decidir igualdad u orden entre dos secuencias, posición a posición<br>Decide equality or order between two sequences, position by position |
| Construcción de una secuencia auxiliar / Building an auxiliary sequence | Crear una secuencia nueva: tabla, buffer o acumulador de resultados<br>Create a new sequence: table, buffer or result accumulator |

**ES:** Los módulos que la usan declaran en su README qué representación eligieron y qué operaciones tuvieron que adaptar, según [`AGENT_Template.md`](../../AGENT_Template.md).

**EN:** Modules using it declare in their README which representation they chose and which operations they had to adapt, per [`AGENT_Template.md`](../../AGENT_Template.md).

---

### 💡 Ejemplo / Example

#### Pseudocódigo / Pseudocode — recursive (`_rec`)

```pseudocode
container recursive
    .- sum_of_first_n_rec(n)
        if n == 0
            return 0
        return n + sum_of_first_n_rec(n - 1)

    .- factorial_rec(n)
        if n == 0
            return 1
        return n * factorial_rec(n - 1)

    .- fibonacci_rec(n)
        if n <= 1
            return n
        return fibonacci_rec(n - 1) + fibonacci_rec(n - 2)

    .- greatest_common_divisor_rec(a, b)
        if b == 0
            return a
        return greatest_common_divisor_rec(b, a % b)

    .- least_common_multiple_rec(a, b)
        return (a * b) / greatest_common_divisor_rec(a, b)
end container
```

#### Pseudocódigo / Pseudocode — recursive_with_accumulator (`_acc`)

```pseudocode
container recursive_with_accumulator
    .- sum_of_first_n_acc(n)
        return sum_of_first_n_acc_help(n, 0)

    .- sum_of_first_n_acc_help(n, acc)
        if n <= 0
            return acc
        return sum_of_first_n_acc_help(n - 1, n + acc)

    .- factorial_acc(n)
        return factorial_acc_help(n, 1)

    .- factorial_acc_help(n, acc)
        if n <= 1
            return acc
        return factorial_acc_help(n - 1, n * acc)

    .- fibonacci_acc(n)
        return fibonacci_acc_help(n, 0, 1)

    .- fibonacci_acc_help(n, acc2, acc1)
        if n <= 0
            return acc2
        if n <= 2
            return acc1 + acc2
        return fibonacci_acc_help(n - 1, acc1, acc1 + acc2)

    .- greatest_common_divisor_acc(a, b)
        return greatest_common_divisor_acc_help(a, b)

    .- greatest_common_divisor_acc_help(a, b)
        if b == 0
            return a
        return greatest_common_divisor_acc_help(b, a % b)

    .- least_common_multiple_acc(a, b)
        return (a * b) / greatest_common_divisor_acc(a, b)
end container
```

#### Pseudocódigo / Pseudocode — iterative (`_ite`)

```pseudocode
container iterative
    .- sum_of_first_n_ite(n)
        result = 0
        for i = 1 to n
            result = result + i
        return result

    .- factorial_ite(n)
        result = 1
        for i = 2 to n
            result = result * i
        return result

    .- fibonacci_ite(n)
        if n <= 1
            return n
        acc2 = 0
        acc1 = 1
        for i = 2 to n
            temp = acc1 + acc2
            acc2 = acc1
            acc1 = temp
        return acc1

    .- greatest_common_divisor_ite(a, b)
        temp = 0
        while b != 0
            temp = b
            b = a % b
            a = temp
        return a

    .- least_common_multiple_ite(a, b)
        return (a * b) / greatest_common_divisor_ite(a, b)
end container
```

## 🧪 Casos de prueba / Test Cases

**ES:** Para cada suite aplicable según los criterios de capacidad indicados
arriba, las pruebas verifican los casos de su enfoque. **EN:** For each suite
applicable under the capability criteria above, tests verify its approach's
cases.

| Módulo | Algoritmo | Entrada | Salida esperada |
|--------|-----------|---------|----------------|
| `recursive` | `sum_of_first_n_rec(n)` | 0 | 0 |
| `recursive` | `sum_of_first_n_rec(n)` | 3 | 6 |
| `recursive` | `factorial_rec(n)` | 0 | 1 |
| `recursive` | `factorial_rec(n)` | 4 | 24 |
| `recursive` | `fibonacci_rec(n)` | 0 | 0 |
| `recursive` | `fibonacci_rec(n)` | 1 | 1 |
| `recursive` | `fibonacci_rec(n)` | 6 | 8 |
| `recursive` | `greatest_common_divisor_rec(a, b)` | 12, 8 | 4 |
| `recursive` | `greatest_common_divisor_rec(a, b)` | 7, 5 | 1 |
| `recursive` | `least_common_multiple_rec(a, b)` | 4, 6 | 12 |
| `recursive` | `least_common_multiple_rec(a, b)` | 6, 8 | 24 |
| `recursive_with_accumulator` | `sum_of_first_n_acc(n)` | 0 | 0 |
| `recursive_with_accumulator` | `sum_of_first_n_acc(n)` | 3 | 6 |
| `recursive_with_accumulator` | `factorial_acc(n)` | 0 | 1 |
| `recursive_with_accumulator` | `factorial_acc(n)` | 4 | 24 |
| `recursive_with_accumulator` | `fibonacci_acc(n)` | 0 | 0 |
| `recursive_with_accumulator` | `fibonacci_acc(n)` | 1 | 1 |
| `recursive_with_accumulator` | `fibonacci_acc(n)` | 6 | 8 |
| `recursive_with_accumulator` | `greatest_common_divisor_acc(a, b)` | 12, 8 | 4 |
| `recursive_with_accumulator` | `greatest_common_divisor_acc(a, b)` | 7, 5 | 1 |
| `recursive_with_accumulator` | `least_common_multiple_acc(a, b)` | 4, 6 | 12 |
| `recursive_with_accumulator` | `least_common_multiple_acc(a, b)` | 6, 8 | 24 |
| `iterative` | `sum_of_first_n_ite(n)` | 0 | 0 |
| `iterative` | `sum_of_first_n_ite(n)` | 3 | 6 |
| `iterative` | `factorial_ite(n)` | 0 | 1 |
| `iterative` | `factorial_ite(n)` | 4 | 24 |
| `iterative` | `fibonacci_ite(n)` | 0 | 0 |
| `iterative` | `fibonacci_ite(n)` | 1 | 1 |
| `iterative` | `fibonacci_ite(n)` | 6 | 8 |
| `iterative` | `greatest_common_divisor_ite(a, b)` | 12, 8 | 4 |
| `iterative` | `greatest_common_divisor_ite(a, b)` | 7, 5 | 1 |
| `iterative` | `least_common_multiple_ite(a, b)` | 4, 6 | 12 |
| `iterative` | `least_common_multiple_ite(a, b)` | 6, 8 | 24 |

---

> **ES:** A partir de este módulo en adelante, **no se incluyen ejemplos de código en lenguajes específicos ni suites de prueba en pseudocódigo**. Las especificaciones se definen mediante pseudocódigo de implementación, y cada implementador debe traducirlo al lenguaje de su elección siguiendo las convenciones y el framework/biblioteca de pruebas que corresponda (por ejemplo, `unittest` en Python, `JUnit` en Java, `testing` en Go, etc.).  
> **EN:** From this module onward, **no specific language code examples or pseudocode test suites are included**. Implementation specifications are defined through pseudocode, and each implementer must translate it to their language of choice following the conventions and the corresponding test framework/library (e.g., `unittest` in Python, `JUnit` in Java, `testing` in Go, etc.).

---

## ✅ Criterios de aceptación / Acceptance Criteria

- [ ] **ES:** Se implementan los cinco algoritmos (suma, factorial, Fibonacci, MCD, MCM) en los enfoques aplicables: `_rec` siempre, `_acc` con TCO garantizado e `_ite` con iteración nativa.
      **EN:** All five algorithms (sum, factorial, Fibonacci, GCD, LCM) are implemented in the applicable approaches: `_rec` always, `_acc` with guaranteed TCO, and `_ite` with native iteration.
- [ ] **ES:** `recursive` usa recursión directa (similar a la definición matemática).
      **EN:** `recursive` uses direct recursion (similar to the mathematical definition).
- [ ] **ES:** Cuando aplica, `recursive_with_accumulator` usa recursión con acumulador (tail-call style).
      **EN:** When applicable, `recursive_with_accumulator` uses accumulator-based recursion (tail-call style).
- [ ] **ES:** Cuando aplica, `iterative` usa bucles o combinadores explícitamente iterativos (sin recursión propia), logrando memoria constante O(1).
      **EN:** When applicable, `iterative` uses loops or explicitly iterative combinators (without its own recursion), achieving constant O(1) memory.
- [ ] **ES:** El proyecto separa el código fuente (`src/`) de las pruebas (`test/`).
      **EN:** The project separates source code (`src/`) from tests (`test/`).
- [ ] **ES:** La implementación usa únicamente la biblioteca estándar del lenguaje, sin dependencias externas; las suites pueden usar una biblioteca o framework de pruebas, incluso externo.
      **EN:** The implementation uses only the language's standard library, with no external dependencies; the suites may use a testing library or framework, including an external one.

---

## 📂 Ubicación esperada / Expected Location

```text
programming_languages/
└── {language}/
    └── core/
        └── foundations/
            └── numbers/
                ├── src/
                │   └── numbers.ext                  # Único archivo: enfoques aplicables / Single file: applicable approaches
                └── test/
                    ├── recursive_tests.ext           # Tests: enfoque recursivo
                    ├── recursive_with_acc_tests.ext  # Tests: enfoque con acumulador
                    ├── iterative_tests.ext           # Tests: enfoque iterativo
                    └── run_tests.ext                 # Punto de entrada
```

> **ES:** Los nombres de las funciones siguen el patrón `algoritmo_(rec|acc|ite)` con helpers privados `algoritmo_(rec|acc|ite)_help`. El árbol ilustra los tres enfoques; las suites aplicables están separadas por enfoque y referencian el mismo `numbers.ext`. Para ejecutar las pruebas, usa el comando propio del framework/biblioteca de tu lenguaje.
> **EN:** Function names follow the pattern `algorithm_(rec|acc|ite)` with private helpers `algorithm_(rec|acc|ite)_help`. The tree illustrates all three approaches; applicable test suites are separated by approach and reference the same `numbers.ext`. To run the tests, use the command provided by your language's test framework/library.

---

## 📚 Referencias / References

| Fuente / Source | Aporte / Contribution |
|---|---|
| Oscar Levin, [*Discrete Mathematics: An Open Introduction*, 4.ª ed., cap. 4](https://discrete.openmathbooks.org/dmoi4/ch_sequences.html), 2024 | Sucesiones, recurrencias e inducción / Sequences, recurrences, and induction |
| Allen B. Downey, *Think Python*, 3.ª ed., [cap. 5](https://allendowney.github.io/ThinkPython/chap05.html) y / and [cap. 7](https://allendowney.github.io/ThinkPython/chap07.html) | Recursión e iteración, con ejemplos en Python / Recursion and iteration, with Python examples |
| [Wolfram MathWorld: Factorial](https://mathworld.wolfram.com/Factorial.html) | Definición y ejemplo del factorial / Factorial definition and example |
| [Wolfram MathWorld: Fibonacci Number](https://mathworld.wolfram.com/FibonacciNumber.html) | Sucesión y recurrencia / Sequence and recurrence |
| [Wolfram MathWorld: Euclidean Algorithm](https://mathworld.wolfram.com/EuclideanAlgorithm.html) | Fundamento del cálculo del MCD / Basis for computing the GCD |
| [Guía de implementación / Implementation guide](../../implementations/04_Numbers.md) | Alternativas de representación y costes / Representation alternatives and costs |
| [Auditoría 04 / Audit 04](../../audits/04_Audited_Numbers.md) | Alcance y resultados registrados del pase / Recorded review scope and results |

## ▶️ Siguiente / Next

👉 Sigue con [`05_Naive_Sort.md`](../algorithms/05_Naive_Sort.md) — Algoritmos elementales de ordenamiento $O(n^2)$ (Selection, Bubble, Insertion).
👉 Continue with [`05_Naive_Sort.md`](../algorithms/05_Naive_Sort.md) — Elementary $O(n^2)$ sorting algorithms (Selection, Bubble, Insertion).

---

*[← Volver a 03_Unit_Test_Calculator](03_Unit_Test_Calculator.md) | [↑ Inicio](../../index.md)*