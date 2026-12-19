---
layout: default
title: Guía 04 — Numbers
nav_exclude: true
---

# 04 — Numbers: implementación por familias y alternativas / family implementations and alternatives

> **ES:** Guía de implementación del módulo. Explica **cómo** y **por qué** el pseudocódigo de la especificación se escribe de forma distinta en cada familia de lenguajes. **No añade requisitos**: los criterios están en [`04_Numbers.md`](../core/foundations/04_Numbers.md) y, si esta guía y la especificación discrepan, manda la especificación.
>
> **EN:** Implementation guide for the module. It explains **how** and **why** the specification's pseudocode is written differently in each language family. It **adds no requirements**: the criteria live in [`04_Numbers.md`](../core/foundations/04_Numbers.md) and, should this guide and the specification disagree, the specification wins.

---

## 1. Qué se conserva y qué cambia / What stays and what changes

**ES:** El módulo presenta **cinco algoritmos** —suma de los primeros `n`, factorial, Fibonacci, MCD y MCM— mediante tres enfoques, con el mismo resultado para los casos correspondientes y distinto reparto del trabajo. La especificación explica qué suites aplican según las capacidades del lenguaje:

- **`_rec` (recursión directa)** es la definición matemática escrita tal cual: `sum(n) = n + sum(n - 1)`. Al volver de la llamada **queda trabajo pendiente** (esa suma que se hace al final), y por eso cada llamada ocupa un marco de pila hasta que la recursión termina.
- **`_acc` (recursión con acumulador)** mueve ese trabajo pendiente a un **parámetro**: `sum(n, acc) = sum(n - 1, acc + n)`. Ya no hay nada que hacer al volver: es una llamada de cola. Si se garantiza TCO, puede ejecutarse sin crecimiento de pila por esas llamadas.
- **`_ite` (iterativo)** expresa las actualizaciones de estado con un bucle:
  los esquemas mostrados usan un número constante de variables.

**Lo que la especificación fija de verdad:** los cinco algoritmos, los 11 casos por variante, la separación código/pruebas, la biblioteca estándar para la implementación y el techo de complejidad. Las suites pueden usar un framework de pruebas externo. **Lo que es solo forma:** cuántas de las tres variantes puede probar tu lenguaje. Eso lo decide el lenguaje, no el módulo.

**EN:** The module presents **five algorithms** —sum of the first `n`, factorial, Fibonacci, GCD and LCM— through three approaches, with the same result for corresponding cases and a different distribution of work. The specification explains which suites apply according to language capabilities. `_rec` can leave work **after** the call, retaining stack frames; `_acc` carries partial results as parameters and makes tail calls; `_ite` expresses the state updates with a loop. Only a guarantee of TCO bounds stack growth for tail calls.

**What the specification actually fixes:** the five algorithms, the 11 cases per variant, the source/test split, the standard library for the implementation, and the complexity ceiling. Test suites may use an external test framework. **What is just form:** how many of the three variants your language can test. The language decides that, not the module.

### Los ejes que cambian aquí / The axes that change here

| Eje / Axis | Pregunta / Question | Si sí / If yes | Si no / If no |
|---|---|---|---|
| **Recursión de cola (TCO)** | ¿El lenguaje/runtime garantiza que una auto-llamada de cola no crece la pila? | `_acc` lleva **su suite** (11 casos más) / `_acc` carries **its suite** (11 more cases) | `_acc` puede servir de puente didáctico, **sin suite propia** / `_acc` can serve as a didactic bridge, **without its own suite** |
| **Iteración nativa / Native iteration** | ¿Hay bucles `for`/`while` o combinadores iterativos? / Are loops or iterative combinators available? | `_ite` lleva **su suite** / `_ite` carries **its suite** | Se omite la suite iterativa / The iterative suite is omitted |
| **Memoria y llamadas / Memory and calls** | ¿Cómo se conserva el estado? / How is state retained? | Pila, TCO o bucle / Stack, TCO, or loop | — |

**ES:** Los dos primeros ejes son **independientes**: de ahí salen las combinaciones de 33 (`rec`+`acc`+`ite`), 22 (`rec`+`acc` o `rec`+`ite`) y 11 (`rec` sola) pruebas. Cada README del módulo declara la suya y por qué.
**EN:** The first two axes are **independent**, which is where the 33 / 22 / 11 test combinations come from. Each module README declares which one applies and why.

---

## 2. Familias: decisiones concretas / Families: concrete decisions

**ES:** Esquemas representativos para el mismo caso —`sum_of_first_n(3) = 6`—; no son transcripciones verificadas de cada lenguaje:
**EN:** Representative sketches for the same case —`sum_of_first_n(3) = 6`—; these are not verified transcriptions for each language:

| Familia (ejemplos) / Family | Se escribe así / It is written like this | Por qué / Why | Qué gana y qué pierde / Gains and loses |
|---|---|---|---|
| **F1** OO con null (`java`, `csharp`, `kotlin`, `scala`…) | `int result = 0;`<br>`for (int i = 1; i <= n; i++) {`<br>`    result += i;`<br>`}`<br>`return result;` | el objeto agrupa el estado y el bucle es explícito | legible y sin sorpresas; el recorrido es manual y verboso |
| **F2** Scripting dinámico (`python`, `ruby`, `javascript`…) | `result = 0`<br>`for i in range(1, n + 1):`<br>`    result += i`<br>`return result` | misma forma que F1, sin tipos declarados / same shape as F1, without declared types | comprobar TCO en el lenguaje/runtime elegido / check TCO in the chosen language/runtime |
| **F3** C-lineage (`c`, `ada`, `cobol`, `forth`, `assembly`) | `int sum = 0;`<br>`for (int i = 1; i <= n; i++) {`<br>`    sum += i;`<br>`}`<br>`return sum;` | control total y memoria manual | control y cero GC; mucha ceremonia (`ada` 196 líneas, `cobol` 440) |
| **F5** Funcional ML/Haskell (`haskell`, `ocaml`, `elm`, `fsharp`…) | `sumFirstNRec n`<br>`  \| n <= 0    = 0`<br>`  \| otherwise = n + sumFirstNRec (n - 1)` | la recursión expresa el recorrido; un acumulador puede pasarse como parámetro | la suma pendiente hace que este ejemplo no sea una llamada de cola |
| **F7** BEAM (`erlang`, `elixir`, `gleam`) | `sum_first_n_rec(0) -> 0;`<br>`sum_first_n_rec(N) -> N + sum_first_n_rec(N - 1).` | el recorrido es recursivo; este ejemplo conserva una suma pendiente | la optimización de llamadas de cola no evita la pila de esta llamada que no es de cola |

**ES:** La diferencia de pila depende de que se garantice TCO para la
llamada concreta, no del nombre de la familia. Sin esa garantía, `_acc`
puede seguir mostrando el estado parcial; en Fibonacci también evita el
trabajo repetido de `_rec`. La especificación condiciona sus suites a TCO.
**EN:** The stack difference depends on a TCO guarantee for the particular
call, not the family name. Without that guarantee, `_acc` can still show
partial state; for Fibonacci it also avoids `_rec`'s repeated work. The
specification conditions its suites on TCO.

---

## 3. Consecuencias: coste, pila y memoria / Consequences: cost, stack and memory

**ES:** Con aritmética de coste constante, suma y factorial toman `O(n)`
pasos y Euclides `O(log(min(a, b) + 1))` para entradas positivas. Fibonacci
directo es exponencial por sus subproblemas repetidos; las versiones con
acumuladores e iterativa toman `O(n)`. Por tanto, los enfoques pueden
diferir tanto en **tiempo** como en **memoria**:

- **`_rec`** mantiene trabajo pendiente en suma, factorial y Fibonacci;
  la profundidad de pila es `O(n)` en estos ejemplos. El MCD directo, en
  cambio, hace una llamada de cola.
- **`_acc`** solo evita el crecimiento de pila de sus llamadas si se
  garantiza TCO. Sin TCO, acumular resultados no elimina por sí solo los
  marcos; en Fibonacci sí evita volver a calcular subproblemas.
- **`_ite`** usa un número constante de variables en los esquemas mostrados;
  el coste real en bytes depende de la representación de enteros y del lenguaje.

**Coste de expresión medido** (líneas de la fuente del módulo por lenguaje, 2026-10-16): de **43** en `elixir` y **46** en `erlang` a **196** en `ada`, **358** en `assembly` y **440** en `cobol`. La diferencia es la forma del lenguaje, no el algoritmo: los cinco algoritmos y sus 11 casos son los mismos en los 50.

**EN:** With constant-cost arithmetic, sum and factorial take `O(n)` steps
and Euclid takes `O(log(min(a, b) + 1))` for positive inputs. Direct Fibonacci
is exponential because it repeats subproblems; accumulator and iterative
versions take `O(n)`. Approaches can therefore differ in **time** as well as
**memory**. Direct sum, factorial, and Fibonacci retain `O(n)` stack frames;
direct GCD makes a tail call. `_acc` avoids growth from its calls only with a
TCO guarantee; even without it, Fibonacci avoids repeated work. The shown
`_ite` sketches use a constant number of variables, while actual bytes depend
on the integer representation and language. The previously measured source
sizes range from 43 lines in Elixir to 440 in COBOL.

---

## 4. Trampas para quien llega nuevo / Traps for newcomers

- **`_acc` sin TCO no garantiza pila constante.** Sigue mostrando el estado parcial y puede evitar trabajo repetido, como en Fibonacci. La especificación no le asigna suite propia sin TCO.
- **En Haskell el `_ite` no es un bucle.** `foldl'` y `until` son la forma idiomática de recorrer de forma iterativa; el módulo acepta combinadores usados explícitamente como iteración.
- **En Elixir no hay una versión iterativa explícita**, y no es un defecto: la forma idiomática de iterar es la recursión con acumulador.
- **`fibonacci_rec` es exponencial a propósito.** Es el coste que el módulo quiere que se vea; no lo «optimices».
- **El tamaño del entero importa menos de lo que parece:** `int` de 32 bits alcanza para los 11 casos en todos los lenguajes, aunque Python, Haskell o Raku trabajen con precisión arbitraria.
- **La combinación de suites la declara tu README**, no esta guía. Si dudas
  sobre TCO, verifica la garantía aplicable del lenguaje, compilador o runtime
  y sus condiciones; no la infieras solo de que un ejemplo parezca funcionar.

**EN:**

- **`_acc` without TCO does not guarantee constant stack.** It still shows
  partial state and may avoid repeated work, as with Fibonacci. The
  specification assigns it no separate suite without TCO.
- **In Haskell `_ite` need not be an imperative loop.** Explicitly iterative
  combinators such as `foldl'` and `until` can express the traversal.
- **Elixir has no explicit iterative version** in this guide: accumulator
  recursion is its idiomatic iteration.
- **`fibonacci_rec` is exponential on purpose.** Do not silently replace the
  educational algorithm with an optimized variant.
- **Integer representation matters.** A 32-bit `int` holds these 11 cases;
  other languages may use arbitrary-precision integers.
- **The README declares the suite combination.** Verify the relevant
  language, compiler, or runtime TCO guarantee and its conditions instead of
  inferring it from a single successful run.

---

## 5. Cómo validar y explicar la elección / Validating and explaining a choice

**ES:** La suite sale de la especificación: los 11 casos de cada variante que tu
lenguaje pueda probar. No añadas una suite para `_acc` sin TCO ni casos de una
variante que el lenguaje no puede escribir; la combinación (33, 22 o 11) se
declara en el README y se justifica con la garantía aplicable y sus condiciones.

**EN:** The suite comes from the specification: the 11 cases of each variant your
language can test. Do not add a suite for `_acc` without TCO or cases of a
variant the language cannot write; the combination (33, 22 or 11) is declared in
the README and justified by the applicable guarantee and its conditions.

**ES:** En el README deja claro:

1. Qué variantes existen en el lenguaje y cuáles llevan suite.
2. Qué garantía de TCO aplica a `_acc` o por qué es un puente didáctico.
3. Qué algoritmo es recursivo y cuál iterativo, y qué caso prueba cada uno.
4. Qué coste de memoria tiene cada variante, no solo el de tiempo.

**EN:** State in the README:

1. Which variants exist in the language and which carry a suite.
2. Which TCO guarantee applies to `_acc`, or why it is a didactic bridge.
3. Which algorithm is recursive and which iterative, and which case tests each.
4. What memory cost each variant has, not just time.

**ES:** Las fuentes y el contexto: qué se exige, en
[`04_Numbers.md`](../core/foundations/04_Numbers.md); el marco de familias, en
[`PARADIGM_FAMILIES.md`](../ruleset/PARADIGM_FAMILIES.md); lo que obliga tu
lenguaje, en [`idioms/{lang}.md`](../ruleset/idioms/); y lo verificado en los 50,
en [`04_Audited_Numbers.md`](../audits/04_Audited_Numbers.md).

**EN:** Sources and context: what is required in
[`04_Numbers.md`](../core/foundations/04_Numbers.md); the family framework in
[`PARADIGM_FAMILIES.md`](../ruleset/PARADIGM_FAMILIES.md); what your language
mandates in [`idioms/{lang}.md`](../ruleset/idioms/); and what was verified
across the 50 in [`04_Audited_Numbers.md`](../audits/04_Audited_Numbers.md).
