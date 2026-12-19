---
layout: default
title: Guía 10 — Searching
nav_exclude: true
---

# 10 — Searching: referencias y variantes / References and variants

**ES:** Esta guía complementa la [especificación](../core/algorithms/10_Searching.md).
Sus alternativas son informativas y no sustituyen las referencias. El módulo
está planificado; no se atribuyen implementaciones ni resultados de pruebas
a los lenguajes.

**EN:** This guide complements the [specification](../core/algorithms/10_Searching.md).
Its alternatives are informational and do not replace the references. The
module is planned; no implementations or test results are attributed to
languages.

## 1. Referencia y alternativas / Reference and alternatives

| Algoritmo / Algorithm | Referencia requerida / Required reference | Alternativas informativas / Informational alternatives |
|---|---|---|
| Linear | Escanear desde el índice cero / Scan from index zero | Escanear desde el final; devuelve otra coincidencia posible / Scan from the end; may return another match |
| Interpolation | Estimación entera entre extremos y guarda de igualdad / Integer endpoint estimate with equal-endpoint guard | Otras estrategias de estimación requieren análisis y guardas propias / Other estimates need their own analysis and guards |
| Jump | Bloques de `floor(sqrt(n))` y barrido lineal / `floor(sqrt(n))` blocks and linear scan | Otros tamaños o varios niveles de salto cambian el análisis / Other sizes or multiple jump levels change the analysis |
| Binary | Intervalo inclusivo y punto medio seguro / Inclusive interval and safe midpoint | Intervalo semiabierto, recursión o búsqueda del primer duplicado / Half-open interval, recursion, or first-duplicate search |

**ES:** La especificación admite cualquier índice coincidente ante duplicados;
que la referencia lineal encuentre el primero no impone ese resultado a las
otras. Una alternativa de primer duplicado tiene un contrato más preciso y
es informativa, no un requisito adicional.

**EN:** The specification permits any matching index for duplicates; the
linear reference finding the first does not impose that result on the others.
A first-duplicate alternative has a narrower contract and is informational,
not an extra requirement.

**ES:** La referencia Jump equilibra aproximadamente `n / m` extremos de
bloque y `m` revisiones con `m = floor(sqrt(n))`; una alternativa con otros
saltos necesita su propio análisis. Interpolación no exige distribución
uniforme para funcionar, pero su coste esperado depende de la distribución.

**EN:** The Jump reference balances approximately `n / m` block endpoints
and `m` checks with `m = floor(sqrt(n))`; an alternative using other jumps
needs its own analysis. Interpolation does not require uniform distribution
for correctness, but its expected cost depends on the distribution.

## 2. Adaptaciones por lenguaje / Language adaptations

**ES:** Elige una secuencia indexable idiomática sin modificarla ni copiarla.
Las cotas de la página principal suponen acceso constante: si una lista
enlazada emula índices recorriéndola, hay que contar ese coste. Bucles y
recursión pueden expresar el mismo algoritmo; la recursión puede añadir pila.
No se delega la búsqueda en la colección o una biblioteca.

**EN:** Choose an idiomatic indexable sequence without mutating or copying it.
The main page's bounds assume constant-time access: if a linked list emulates
indices by traversal, account for that cost. Loops and recursion can express
the same algorithm; recursion may add stack use. Do not delegate searching to
the collection or a library.

**ES:** Los enteros y el índice o indicador deben ser representables y no
ambiguos. En tipos acotados, protege el punto medio, los límites del salto y
la resta y multiplicación de interpolación con aritmética exacta o un método
equivalente demostrado; comprueba extremos iguales antes de dividir. Documenta
la adaptación sin tratar una secuencia vacía como una ausencia.

**EN:** Integers and the index or indicator must be representable and
unambiguous. For bounded types, protect the midpoint, jump bounds, and
interpolation subtraction and multiplication with exact arithmetic or a
demonstrably equivalent method; check equal endpoints before division.
Document the adaptation without treating an empty sequence as absence.

**ES:** Los costes de búsqueda suponen que la precondición de orden ya se
cumple. Si el llamador verifica, copia u ordena, cuenta ese coste aparte;
una preparación puede reutilizarse en varias consultas. Un índice devuelto
después de ordenar pertenece a la secuencia ordenada, no necesariamente a
la original.

**EN:** Search costs assume the ordering precondition already holds. If the
caller verifies, copies, or sorts, account for that cost separately; a
preparation can be reused for several queries. An index returned after
sorting belongs to the sorted sequence, not necessarily the original.

## 3. Validación / Validation

**ES:** Prueba presentes y ausentes, bordes, duplicados, negativos y extremos
iguales. Comprueba que cada resultado exitoso indexa el objetivo y que la
entrada no cambió. Prepara la copia ordenada de composición **antes** de llamar
a la búsqueda. El README declara representación, costes, indicador,
aritmética y adaptaciones realmente elegidas.

**EN:** Test present and absent values, boundaries, duplicates, negatives,
and equal endpoints. Check each successful result indexes the target and that
input remains unchanged. Prepare the composition's sorted copy **before**
calling search. The README states the actual representation, costs, indicator,
arithmetic, and adaptations.

## 4. Familias y acceso / Families and access

**ES:** Las [familias prácticas](../ruleset/PARADIGM_FAMILIES.md) orientan
la expresión, no aseguran que una colección determinada ofrezca índices de
coste constante. La búsqueda no modifica ni copia la entrada para prepararla.

**EN:** The [practical families](../ruleset/PARADIGM_FAMILIES.md) guide
expression, but do not guarantee constant-time indexing for a particular
collection. Search does not mutate or copy input to prepare it.

| Grupo / Group | Forma de expresar las búsquedas / How to express searches |
|---|---|
| F1–F4, V1 | Bucles e índices sobre colección o vista de solo lectura; comprobar límites y aritmética / Loops and indices over a read-only collection or view; check bounds and arithmetic |
| F5–F7, V2 | Recursión o iteración sobre secuencia ya indexable; las decisiones de intervalo viajan como argumentos / Recursion or iteration over an already indexable sequence; interval decisions travel as arguments |
| F8 | Clase transversal que conserva V1; no exige implementar ambas formas / Cross-cutting class retaining V1; does not require both forms |
| F9, V4 | Relación sobre entrada concreta, objetivo e índice o indicador; conservar las precondiciones de orden / Relation over ground input, target, and index or indicator; preserve ordering preconditions |

**ES:** Linear puede recorrer de izquierda a derecha sin acceso aleatorio,
pero Jump, Binary e Interpolation requieren consultar posiciones y sus cotas
suponen índices de coste constante. Emular cada índice recorriendo una lista
puede empeorar el coste; copiar la entrada dentro de la búsqueda no es una
adaptación autorizada. El README declara las limitaciones sin atribuirles
la cota del array. La recursión añade pila si no hay optimización garantizada.

**EN:** Linear can traverse left to right without random access, but Jump,
Binary, and Interpolation inspect positions and their bounds assume
constant-time indexing. Emulating every index by traversing a list can worsen
cost; copying input inside search is not an authorized adaptation. The README
states limitations without attributing array bounds to them. Recursion adds
stack unless optimization is guaranteed.

## 5. Intervalo recursivo / Recursive interval

**ES:** La referencia binaria usa un bucle; esta alternativa mueve el mismo
intervalo inclusivo a argumentos. No copia ni divide físicamente la colección.
El punto medio evita sumar los extremos; el indicador y la validación de
entrada nula se resuelven en la operación pública.

**EN:** The binary baseline uses a loop; this alternative moves the same
inclusive interval into arguments. It does not copy or physically split the
collection. The midpoint avoids adding endpoints; the public operation handles
the indicator and null-input validation.

```pseudocode
binary_interval(arr, target, low, high)
    if low > high: return failure_indicator
    mid = low + div(high - low, 2)
    if arr[mid] == target: return mid
    if arr[mid] < target:
        return binary_interval(arr, target, mid + 1, high)
    return binary_interval(arr, target, low, mid - 1)
```

**ES:** Se llama con `low = 0`, `high = size(arr) - 1`. Cada llamada
descarta al menos el punto medio y reduce el intervalo; para `n >= 2` hace
`O(log n)` consultas con acceso constante. La pila puede crecer `O(log n)`.
Un resultado con duplicados puede ser cualquier coincidencia, como en la
referencia; Linear sigue encontrando la primera.

**EN:** Call with `low = 0`, `high = size(arr) - 1`. Each call discards at
least the midpoint and shrinks the interval; for `n >= 2` it makes
`O(log n)` probes with constant-time access. The stack may grow `O(log n)`.
A result with duplicates may be any match, as in the baseline; Linear still
finds the first.

## 6. Recorrido lineal por cola / Linear traversal by tail

**ES:** Si la secuencia ofrece cabeza y cola compartida, Linear puede
recorrerla sin simular acceso aleatorio ni copiarla. El índice cuenta los
elementos ya descartados. El envoltorio valida la entrada y comienza con
`index = 0`; la primera igualdad termina la búsqueda.

**EN:** If the sequence offers a head and shared tail, Linear can traverse
it without emulating random access or copying it. The index counts already
discarded elements. The wrapper validates input and starts with `index = 0`;
the first equality ends the search.

```pseudocode
linear_tail(remaining, target, index)
    if remaining is empty: return failure_indicator
    if head(remaining) == target: return index
    return linear_tail(tail(remaining), target, index + 1)
```

**ES:** Si obtener la cola no copia y cuesta `O(1)`, hay `O(n)` trabajo;
la pila puede ocupar `O(n)` salvo optimización garantizada. Si obtener la
cola copia, esa variante no cumple el requisito de no copiar. Este recorrido
no justifica atribuir acceso constante a Jump, Binary o Interpolation.

**EN:** If obtaining a tail is `O(1)` and does not copy, work is `O(n)`;
the stack can take `O(n)` unless optimization is guaranteed. If obtaining a
tail copies, this variant does not meet the no-copy requirement. This
traversal does not justify attributing constant-time access to Jump, Binary,
or Interpolation.
