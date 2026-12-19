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
| Binary | Intervalo inclusivo y punto medio seguro / Inclusive interval and safe midpoint | Intervalo semiabierto, recursión o búsqueda del primer duplicado / Half-open interval, recursion, or first-duplicate search |
| Jump | Bloques de `floor(sqrt(n))` y barrido lineal / `floor(sqrt(n))` blocks and linear scan | Otros tamaños o varios niveles de salto cambian el análisis / Other sizes or multiple jump levels change the analysis |
| Interpolation | Estimación entera entre extremos y guarda de igualdad / Integer endpoint estimate with equal-endpoint guard | Otras estrategias de estimación requieren análisis y guardas propias / Other estimates need their own analysis and guards |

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
