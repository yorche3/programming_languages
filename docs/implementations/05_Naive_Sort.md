---
layout: default
title: Guía 05 — Naive Sort
nav_exclude: true
---

# 05 — Naive Sort: implementación por familias y alternativas
# 05 — Naive Sort: family implementations and alternatives

> **ES:** Guía de implementación del módulo. Explica **cómo** y **por qué** los tres ordenamientos elementales se escriben de forma distinta en cada familia de lenguajes. **No añade requisitos**: los criterios están en [`05_Naive_Sort.md`](../core/algorithms/05_Naive_Sort.md) y, si esta guía y la especificación discrepan, manda la especificación.
>
> **EN:** Implementation guide for the module. It explains **how** and **why** the three elementary sorts are written differently in each language family. It **adds no requirements**: the criteria live in [`05_Naive_Sort.md`](../core/algorithms/05_Naive_Sort.md) and, should this guide and the specification disagree, the specification wins.

---

## 1. Qué se conserva y qué cambia / What stays and what changes

**ES:** El módulo pide **tres algoritmos** —selección, burbuja e inserción— sobre la **misma secuencia de enteros**, y la diferencia entre ellos no es el resultado (los tres ordenan) sino **qué se mueve y cuándo**:

- **Selección** crece un prefijo ya ordenado y, en cada pasada, **busca el mínimo del resto** y lo coloca en la frontera. Para `n >= 1`, la referencia hace como máximo `n - 1` intercambios, además de muchas comparaciones.
- **Burbuja** compara **pares adyacentes** y sube el mayor al final en cada pasada. Su rasgo propio es la **bandera de corte**: si una pasada completa no intercambia nada, el resto ya está ordenado y el algoritmo termina antes. Sin esa bandera la burbuja es $O(n^2)$ siempre; con ella es $O(n)$ sobre una secuencia ya ordenada.
- **Inserción** crece un prefijo ordenado de uno en uno: toma el elemento siguiente y **desplaza** los mayores hacia la derecha hasta encontrar su hueco. En la referencia indexada cuesta $O(n)$ sobre una secuencia ya ordenada; en general cuesta $O(n + I)$, donde $I$ es el número de inversiones.

**Lo que la especificación fija de verdad:** los tres algoritmos, los 7 casos, la comparación **paso a paso** (sin ordenamiento ni selección de la biblioteca, decisión del autor del 2026-10-17), el corte temprano de la burbuja, el indicador de fallo sin excepciones ni `Option`/`Result`, la secuencia vacía devuelta igual, la representación declarada en el README, el techo $O(n^2)$ y la separación código/pruebas. **Lo que es solo forma:** si la secuencia se ordena in-place o se devuelve una copia, si los tres algoritmos viven en un archivo o en tres, y cómo se expresa el corte de la burbuja.

**EN:** The module asks for **three algorithms** —selection, bubble and insertion— over the **same integer sequence**, and what separates them is not the result (all three sort) but **what moves and when**: selection grows a sorted prefix and finds the minimum of the rest (at most `n - 1` swaps in the reference, for `n >= 1`); bubble compares **adjacent pairs** and its own trait is the **early-exit flag** (a pass with no swaps ends the sort, making it $O(n)$ on already sorted input); indexed insertion shifts greater elements right and costs $O(n)$ on sorted input, or $O(n + I)$ in general, where $I$ is the number of inversions.

**ES:** Una inversión es un par de posiciones `i < j` con `arr[i] > arr[j]`.
Contarlas concreta cuánto desorden afecta a inserción; «casi ordenada» por sí
solo no garantiza tiempo lineal.
**EN:** An inversion is a pair of positions `i < j` with `arr[i] > arr[j]`.
Counting them quantifies the disorder affecting insertion; “nearly sorted”
alone does not guarantee linear time.

**What the specification actually fixes:** the three algorithms, the 7 cases, **step-by-step** comparison (no library sort and no library selection, author's decision of 2026-10-17), bubble's early exit, the failure indicator with no exceptions and no `Option`/`Result`, the empty sequence returned as is, the representation declared in the README, the $O(n^2)$ ceiling and the source/test split. **What is just form:** in-place versus returned copy, one file or three, and how the early exit is expressed.

### Los ejes que cambian aquí / The axes that change here

| Eje / Axis | Pregunta / Question | Si sí / If yes | Si no / If no |
|---|---|---|---|
| **Mutabilidad de la secuencia** | ¿Se puede modificar la secuencia recibida? | In-place o copia: selección y burbuja **intercambian**, inserción **desplaza** | Se construye una copia ordenada y se devuelve; inserción reconstruye la cola |
| **Iteración nativa** | ¿Hay bucles `for`/`while`? | Bucles con índices | Recursión: la burbuja es *pasada + recursión*, la inserción es `insert` sobre la cola ya ordenada |
| **Indicador de fallo representable** | ¿La secuencia admite un valor ausente (`null`, `nil`, `undef`, `()`)? | Se devuelve ese valor tal cual | El README declara que el tipo de secuencia no admite ausencia (F5, F6 y las familias cuyo tipo no lo permite) |
| **Memoria extra** | ¿Cuánto cuesta ordenar? | Las referencias indexadas in-place usan $O(1)$ auxiliar | Una copia ocupa $O(n)$; reconstrucciones y pila requieren análisis de la variante |

**ES:** El **tipo de secuencia** limita la elección: una lista inmutable no
permite ordenar in-place; cuando es mutable, la especificación permite
ordenarla o devolver una copia. El segundo y el tercer ejes son independientes.
**EN:** The **sequence type** limits the choice: an immutable list cannot be
sorted in-place; when mutable, the specification permits sorting it or returning
a copy. The second and third axes are independent.

---

## 2. Familias: decisiones concretas / Families: concrete decisions

**ES:** Lo que separa a las familias no es el resultado —las tres ordenan— sino **cómo se define recorrer una secuencia** y **qué se puede tocar** al hacerlo. Ahí está el cambio real: dónde vive el «apuntador», si existe el acceso por índice y qué se hace cuando no hay nada que devolver.
**EN:** What separates the families is not the result — all three sort — but **how traversal is defined** and **what may be touched** while doing it. That is the real change: where the “pointer” lives, whether indexed access exists, and what happens when there is nothing to return.

| Familia / Family | Cómo define el recorrido / How it defines traversal | Qué puede mutar / What it may mutate | Cómo trata la ausencia / How it handles absence | Variante / Variant |
|---|---|---|---|---|
| **F1** OO con null | Contenedor indexable: se avanza con índices enteros y la longitud es del propio contenedor | La secuencia recibida | Un valor nulo del mismo tipo | 3 |
| **F2** Scripting dinámico | Igual que F1, pero sin tipos: el índice es un entero por convención, no por contrato | La secuencia recibida | Un valor «sin valor» | 3, con el contrato sostenido por la suite |
| **F3** C-lineage | Array y longitud explícita: el recorrido es aritmética de índices y el final se reconoce por la longitud | Memoria propia | Puntero nulo o centinela del dominio | 3 |
| **F4** Sistemas modernos | Vista o slice con longitud: se indexa, pero una vista no es una copia | El buffer o la vista, según el tipo | Ausencia tipada o par «valor + bandera» | 3; el coste de la vista no es el de la copia |
| **F5** Funcional ML/Haskell | La secuencia es una lista: sólo se descompone en cabeza y cola, y cada paso se decide por casos | Nada | La secuencia no admite ausencia: se declara | 5 |
| **F6** Lisp | Un término (lista o par): recorrido recursivo con funciones de apoyo para localizar y extraer | Sólo si el lenguaje ofrece celdas mutables | Lista vacía, falso o nulo | 5, con helpers propios |
| **F7** BEAM | Lista inmutable y recursión de cola: el estado del recorrido viaja en argumentos | Nada | Un valor ausente del dominio | 5; la pasada devuelve el corte |
| **F8** Multi-paradigma | Depende del tipo elegido: indexable mutable o colección inmutable | Según el tipo | Según el tipo | 3 o 5; el README declara cuál |
| **F9** Lógico | No hay recorrido imperativo: el orden se expresa como relación y el motor unifica | Nada | Fallo de unificación | Variante relacional, declarada en el README |

**ES:** Las variantes ilustran cómo cambian el recorrido, la representación
y la construcción del resultado. Sus comparaciones y costes concretos
pueden diferir aunque produzcan el mismo orden.
**EN:** The variants illustrate changes in traversal, representation, and
result construction. Their exact comparisons and costs can differ even when
they produce the same order.

---

## 3. La variante del módulo: secuencia indexable / The module's variant: indexable sequence

**ES:** Es la de la especificación, repetida aquí para poder compararla. Todo lo que hace falta para recorrer está en dos enteros y en el operador de índice: el apuntador es `i`/`j` y se devuelve **la misma** secuencia.
**EN:** This is the specification's own, repeated here so it can be compared. Everything needed to traverse lives in two integers and the index operator: the pointer is `i`/`j` and **the same** sequence is returned.

```pseudocode
selection_sort(arr)
    if arr is null or invalid: return failure_indicator
    n = size(arr)
    if n <= 1: return arr
    for i = 0 to n - 2
        min_idx = i
        for j = i + 1 to n - 1
            if arr[j] < arr[min_idx]: min_idx = j
        if min_idx != i: swap(arr, i, min_idx)
    return arr

bubble_sort(arr)
    if arr is null or invalid: return failure_indicator
    n = size(arr)
    if n <= 1: return arr
    for i = 0 to n - 2
        swapped = false
        for j = 0 to n - 2 - i
            if arr[j] > arr[j + 1]
                swap(arr, j, j + 1)
                swapped = true
        if not swapped: break
    return arr

insertion_sort(arr)
    if arr is null or invalid: return failure_indicator
    n = size(arr)
    if n <= 1: return arr
    for i = 1 to n - 1
        key = arr[i]
        j = i - 1
        while j >= 0 and arr[j] > key
            arr[j + 1] = arr[j]
            j = j - 1
        arr[j + 1] = key
    return arr
```

**ES:** El corte es la bandera `swapped`. Y el mínimo se busca con un bucle (`for j`), no con una función: por eso este pseudocódigo hace visible el conteo de comparaciones.
**EN:** The early exit is the `swapped` flag, and the minimum is found with a loop (`for j`), not a function — which is why this pseudocode makes the comparison count visible.

## 4. Variante del apuntador: no se indexa, pero sí se muta / Pointer variant: no indexing, but mutation allowed

**ES:** Cuando la secuencia es una estructura enlazada, `arr[j]` no existe: el recorrido avanza con un cursor y la posición se recuerda guardando el cursor, no un índice. El algoritmo no cambia; cambia que cada paso pide `siguiente(cursor)`.
**EN:** When the sequence is a linked structure, `arr[j]` does not exist: traversal advances a cursor and position is remembered by keeping the cursor, not an index. The algorithm does not change; what changes is that each step asks for `siguiente(cursor)`.

```pseudocode
selection_sort(seq)
    if seq is null or invalid: return failure_indicator
    cursor = primero(seq)
    while cursor != fin
        best = cursor
        scan = siguiente(cursor)
        while scan != fin
            if valor(scan) < valor(best): best = scan
            scan = siguiente(scan)
        if best != cursor: intercambiar_valores(cursor, best)
        cursor = siguiente(cursor)
    return seq

bubble_sort(seq)
    if seq is null or invalid: return failure_indicator
    swapped = true
    while swapped
        swapped = false
        cursor = primero(seq)
        while cursor != fin and siguiente(cursor) != fin
            if valor(cursor) > valor(siguiente(cursor))
                intercambiar_valores(cursor, siguiente(cursor))
                swapped = true
            cursor = siguiente(cursor)
    return seq
```

**ES:** `primero` y `siguiente` son operaciones de apoyo y `fin` representa el
final. La condición de burbuja evalúa `and` de izquierda a derecha y evita
consultar el siguiente de `fin`. El mínimo se busca mediante comparaciones
propias, no con `min`/`max` de biblioteca. Una inserción sobre lista mutable
puede re-enlazar nodos; la variante 5 muestra otra opción, inmutable.
**EN:** `primero` and `siguiente` are helper operations and `fin` denotes the
end. Bubble's condition evaluates `and` left to right and avoids querying the
successor of `fin`. The minimum is found with explicit comparisons, not
library `min`/`max`. Insertion on a mutable list can re-link nodes; variant 5
shows a different, immutable option.

## 5. La variante por casos: no se muta nada / The clause-based variant: nothing is mutated

**ES:** Es la forma de las familias que no pueden mutar. Ya no hay apuntador: el recorrido **es** la descomposición en cabeza y cola, y cada algoritmo se escribe como casos. Lo que en la variante 3 era una bandera, aquí es un valor que la pasada devuelve; lo que era un índice, aquí es la posición del elemento dentro de la lista.
**EN:** This is the form used by families that cannot mutate. There is no pointer any more: traversal **is** the head/tail decomposition, and each algorithm is written as clauses. What was a flag in variant 3 is a value the pass returns; what was an index is the element's position in the list.

```pseudocode
# selección: se extrae el mínimo y se ordena el resto
selection_sort([])    = []
selection_sort([h|t]) = m :: selection_sort(quitar_una(m, [h|t]))
    where m = minimo([h|t])          # devuelve el ELEMENTO mínimo, no su índice

# burbuja: la pasada devuelve la lista y si cambió algo
bubble_sort(xs)
    (lista, cambio) = pasada(xs)
    if not cambio: return lista
    return bubble_sort(lista)

pasada([])      = ([], false)
pasada([x])     = ([x], false)
pasada(x::y::t)
    if x > y
        (resto, _) = pasada(x::t)
        return (y :: resto, true)
    (resto, cambio) = pasada(y::t)
    return (x :: resto, cambio)

# inserción: se ordena la cola y se inserta la cabeza
insertion_sort([])    = []
insertion_sort([h|t]) = insertar(h, insertion_sort(t))

insertar(x, [])   = [x]
insertar(x, y::t) = if x <= y then x :: y :: t
                    else y :: insertar(x, t)
```

**ES:** `minimo` recibe una lista no vacía y devuelve un elemento, hallado con
comparaciones propias; `quitar_una` recibe ese elemento y la lista y devuelve
una lista sin una de sus apariciones. La pasada de burbuja devuelve tanto la
lista como la bandera, propagando cualquier cambio de la cola. La ausencia
se **declara** en el README del lenguaje.
**EN:** `minimo` takes a nonempty list and returns an element found with
explicit comparisons; `quitar_una` takes that element and the list and returns
a list with one occurrence removed. Bubble's pass returns both the list and
the flag, propagating any change in the tail. Absence is **declared** in the
language's README.

---

**ES:** Las variantes producen el mismo orden de valores, pero no
necesariamente realizan las mismas comparaciones o asignaciones.
**EN:** The variants produce the same value order, but do not necessarily
perform the same comparisons or allocations.

---

## 6. Consecuencias, leídas desde el pseudocódigo / Consequences, read from the pseudocode

**ES:** El límite de tiempo $O(n^2)$ lo fija la especificación. Para
comprobarlo hay que analizar la representación concreta, no solo contar los
bucles o llamadas:

- **3 — índices mutables.** Con acceso e intercambio constantes, los esquemas
  usan $O(1)$ espacio auxiliar, sin contar una copia opcional.
- **4 — cursores mutables.** Avanzar al siguiente nodo y guardar cursores
  puede costar $O(1)$ por operación; acceder repetidamente por posición en
  una lista enlazada puede añadir recorridos. La burbuja ilustrada no acorta
  la pasada como la referencia indexada, aunque sí conserva el corte temprano.
- **5 — listas inmutables.** La salida ocupa $O(n)$ y las pasadas o inserciones
  reconstruyen listas; en el peor caso pueden acumularse $O(n^2)$ asignaciones.
  La memoria simultánea y la pila dependen de la implementación y de la TCO.
- **Corte temprano.** La pasada sin cambios detiene burbuja tanto con bucles
  como con recursión; la TCO afecta a la pila, no a esa condición. Inserción
  también depende del orden de entrada, independientemente de ese corte.

**Coste de expresión medido** (líneas de la fuente del módulo por lenguaje, 2026-10-17): de **73** en `ruby` y **119** en `erlang` a **375** en `clojure`, **447** en `cobol` y **751** en `assembly`. Los tres algoritmos y sus 7 casos son los mismos en los 50.

**EN:** The specification fixes an $O(n^2)$ time limit; meeting it requires
analysing the chosen representation. With constant-time access and swaps, 3
uses $O(1)$ auxiliary space, excluding an optional copy. In 4, advancing a
cursor can be $O(1)$ but repeated positional access can add traversals; its
illustrated bubble pass does not shrink as in the indexed reference. In 5,
the output occupies $O(n)$ and reconstruction can allocate $O(n^2)$ nodes in
the worst case; peak memory and stack use depend on the implementation and
tail-call optimisation. Early exit works with loops or recursion; TCO affects
stack use, not the stop condition. Insertion also depends on input order.
Measured expression cost: 73 lines in Ruby to 751 in Assembly.

---

## 7. Trampas para quien llega nuevo / Traps for newcomers

- **`min`/`max` de la biblioteca no valen para el paso interno.** La especificación pide comparaciones **paso a paso**; usar el mínimo del sistema esconde justo el conteo que el módulo quiere enseñar. La regla se ancla a esa frase del enunciado, no a un criterio aparte.
- **La bandera de corte tiene tres formas legítimas**: una variable (`swapped`, en las variantes 3 y 4), una pasada que devuelve la lista y si cambió (variante 5) o una pasada recursiva (variante 5). Lo que no vale es una burbuja que nunca mira si la pasada intercambió algo.
- **Los 7 casos van sobre una copia del fixture cuando la función ordena in-place.** Si no, el segundo algoritmo recibe una secuencia ya ordenada y el caso no prueba nada.
- **`-1` no es una secuencia.** En este módulo el indicador representable es un valor ausente (`null`, `nil`, `undef`, `()`, `nothing`); las familias cuyo tipo no lo admite lo **declaran** en su README y no es un defecto.
- **En la variante por casos la inserción no es un bucle.** `insertar(h, insertion_sort(t))` ordena la cola y luego inserta la cabeza: no es una versión «rara», es el mismo algoritmo leído al revés.
- **El tipo condiciona el in-place.** Si la secuencia es inmutable, se devuelve una copia; si es mutable, la especificación permite ambas opciones. El README declara la elegida.
- **La representación es parte del módulo.** Array, lista, slice o `int[]` — el README del lenguaje declara cuál usa y por qué.

---

## 8. Cómo validar y explicar la elección / Validating and explaining a choice

**ES:** La suite toma los 7 casos de la especificación. Si los algoritmos
ordenan in-place, cada caso se ejecuta sobre una **copia del fixture**: si no, el
segundo algoritmo recibe una secuencia ya ordenada y el caso no prueba nada.
Añade la comprobación que el caso pide —el corte temprano con una secuencia ya
ordenada y el indicador cuando la entrada inválida es representable—, no una
comparación de formas internas distintas a la variante elegida.

**EN:** The suite takes the specification's 7 cases. If the algorithms
sort in-place, each case runs on a **copy of the fixture**: otherwise the second
algorithm receives an already sorted sequence and the case proves nothing. Add
the check the case asks for —the early exit on an already sorted sequence and the
indicator when invalid input is representable—, not a comparison against
internal shapes other than the chosen variant.

**ES:** En el README deja claro:

1. Qué representación de secuencia existe (array, lista, slice o `int[]`) y por qué.
2. Si se ordena in-place o se devuelve una copia, y qué cuesta cada una.
3. Cómo se expresa el corte temprano y qué caso lo prueba.
4. Qué indicador de fallo usa el tipo de retorno y qué pasa con la secuencia vacía.
5. Que las comparaciones son paso a paso, sin `sort`, `min` ni `max` de biblioteca.
6. Si los tres algoritmos viven en un archivo o en tres.

**EN:** State in the README:

1. Which sequence representation exists (array, list, slice or `int[]`) and why.
2. Whether it sorts in-place or returns a copy, and what each costs.
3. How the early exit is expressed and which case tests it.
4. Which failure indicator the return type uses and what happens with the empty sequence.
5. That comparisons are step by step, with no library `sort`, `min` or `max`.
6. Whether the three algorithms live in one file or three.

**ES:** Las fuentes y el contexto: qué se exige, en
[`05_Naive_Sort.md`](../core/algorithms/05_Naive_Sort.md); el marco de familias,
en [`PARADIGM_FAMILIES.md`](../ruleset/PARADIGM_FAMILIES.md); lo que obliga tu
lenguaje, en [`idioms/{lang}.md`](../ruleset/idioms/); y lo verificado en los 50,
en [`05_Audited_Naive_Sort.md`](../audits/05_Audited_Naive_Sort.md).

**EN:** Sources and context: what is required in
[`05_Naive_Sort.md`](../core/algorithms/05_Naive_Sort.md); the family framework
in [`PARADIGM_FAMILIES.md`](../ruleset/PARADIGM_FAMILIES.md); what your language
mandates in [`idioms/{lang}.md`](../ruleset/idioms/); and what was verified
across the 50 in [`05_Audited_Naive_Sort.md`](../audits/05_Audited_Naive_Sort.md).
