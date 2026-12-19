---
layout: default
title: Guía 12 — String Properties and Naïve Patterns
nav_exclude: true
---

# 12 — Patterns: referencias y variantes / References and variants

**ES:** Esta guía complementa la [especificación](../core/text/12_Patterns.md).
Compara la referencia y sus alternativas; no añade requisitos ni atribuye
implementaciones a lenguajes. Los comodines siguen siendo opcionales.

**EN:** This guide complements the [specification](../core/text/12_Patterns.md).
It compares the reference and alternatives; it adds no requirements and
attributes no implementations to languages. Wildcards remain optional.

## 1. Referencia y alternativas / Reference and alternatives

| Operación / Operation | Referencia / Baseline | Alternativas / Alternatives |
|---|---|---|
| Palíndromo / Palindrome | Dos extremos, sin copia, normalizando al comparar / Two ends, no copy, normalizing while comparing | Expresar los extremos con recursión; materializar una copia normalizada para explicarla, contando su memoria / Express ends recursively; materialize a normalized copy for explanation, counting its memory |
| Anagrama / Anagram | 128 contadores, incrementos y decrementos / 128 counters, increments and decrements | Dos tablas de frecuencias y comparación; ordenar los textos es informativo, no cumple la referencia de conteo / Two frequency tables and comparison; sorting texts is informational and does not meet the counting reference |
| Búsqueda ingenua / Naïve search | Intentar cada inicio, devolver el primero / Try each start, return the first | Bucles, recursión o ventanas explícitas; KMP es otro algoritmo del módulo 13 / Loops, recursion, or explicit windows; KMP is a different algorithm in module 13 |
| Comodín opcional / Optional wildcard | Texto completo, `?` una unidad y `*` cero o más / Full text, `?` one unit and `*` zero or more | Retroceso con último `*` o programación dinámica, con costes propios / Backtracking with last `*` or dynamic programming, with separate costs |

**ES:** La normalización de propiedades ignora únicamente los cuatro blancos
y caja ASCII. Búsqueda y comodines comparan literalmente las demás unidades.
Las alternativas no amplían el dominio ASCII de anagramas ni convierten la
búsqueda ingenua en una búsqueda optimizada.

**EN:** Property normalization ignores only the four whitespace characters
and ASCII case. Search and wildcards compare other units literally.
Alternatives do not expand the ASCII anagram domain or turn naïve search into
an optimized search.

## 2. Familias y representación / Families and representation

**ES:** Las [familias prácticas](../ruleset/PARADIGM_FAMILIES.md) orientan
la expresión, no garantizan la unidad nativa ni los costes de una colección.
Documenta los hechos comprobados para el tipo y el lenguaje elegidos.

**EN:** The [practical families](../ruleset/PARADIGM_FAMILIES.md) guide
expression, but do not guarantee a native unit or collection costs. Document
facts verified for the chosen type and language.

| Grupo / Group | Opciones / Options |
|---|---|
| F1–F4, V1 | Índices y contadores mutables propios; no mutar los textos recibidos / Own indices and mutable counters; do not mutate received texts |
| F5–F7, V2 | Estado explícito y secuencia de frecuencias apropiada; contar reconstrucciones y pila / Explicit state and appropriate frequency sequence; count rebuilding and stack |
| F8 | Clase transversal que conserva V1; no obliga a dos variantes / Cross-cutting class retaining V1; does not require two variants |
| F9, V4 | Relaciones sobre entradas concretas y resultados; declarar errores e indicador sin confundir fallo de búsqueda con entrada inválida / Relations over ground inputs and results; declare errors and indicator without confusing no match with invalid input |

**ES:** Al indexar UTF-8 por bytes, `"ñx"` devuelve `2` para `"x"`; por
puntos de código devuelve `1`. En UTF-16, `?` puede coincidir con una unidad
de un par sustituto, no necesariamente con el carácter percibido. Ninguna
opción convierte una unidad en grafema. El módulo 13 y su oráculo deben usar
la misma unidad.

**EN:** When indexing UTF-8 by bytes, `"ñx"` returns `2` for `"x"`; by code
point it returns `1`. In UTF-16, `?` may match one unit of a surrogate pair,
not necessarily the perceived character. No option turns a unit into a
grapheme. Module 13 and its oracle must use the same unit.

**ES:** Una lista enlazada puede recorrer los extremos o acceder por índice
con costes distintos de un array; materializar una secuencia cuenta como
tiempo y espacio adicionales. Si una representación no permite detectar
nulos, documenta ese caso no representable. `ascii_code` debe reconocer
ASCII en la codificación elegida; no supongas que todos los bytes de todos
los entornos usan la misma codificación. Cada símbolo ASCII tiene que poder
reconocerse como una unidad: UTF-8 por bytes y UTF-16 por *code units* son
ejemplos, pero un byte aislado de UTF-16 no cumple esa condición. Cuando se
requiera una representación equivalente, sus índices y coste se declaran.

**EN:** A linked list may traverse ends or access indices at different costs
from an array; materializing a sequence adds time and space. If a
representation cannot express null, document that unrepresentable case.
`ascii_code` must recognize ASCII in the chosen encoding; do not assume all
bytes in every environment use the same encoding. Each ASCII symbol must be
recognizable as one unit: UTF-8 bytes and UTF-16 code units are examples, but
an isolated UTF-16 byte does not meet that condition. When an equivalent
representation is needed, declare its indices and cost.

## 3. Palíndromo recursivo / Recursive palindrome

**ES:** Esta forma conserva los dos extremos y no construye una cadena
normalizada. El envoltorio valida la entrada y llama con `0` y
`size(text) - 1`; `is_blank` y `lower_ascii` siguen la especificación.
El estado ya comparado se conserva fuera del intervalo.

**EN:** This form retains two ends and builds no normalized string. The
wrapper validates input and calls with `0` and `size(text) - 1`; `is_blank`
and `lower_ascii` follow the specification. Previously compared state remains
outside the interval.

```pseudocode
palindrome_between(text, left, right)
    if left >= right: return true
    if is_blank(text[left]):
        return palindrome_between(text, left + 1, right)
    if is_blank(text[right]):
        return palindrome_between(text, left, right - 1)
    if lower_ascii(text[left]) != lower_ascii(text[right]): return false
    return palindrome_between(text, left + 1, right - 1)
```

**ES:** Cada llamada reduce el intervalo. Con acceso constante hace `O(n)`
trabajo, pero puede ocupar `O(n)` pila si el lenguaje no garantiza
optimización aplicable; no se presenta esa pila como `O(1)`.

**EN:** Each call shrinks the interval. With constant-time access it does
`O(n)` work, but can use `O(n)` stack if the language does not guarantee an
applicable optimization; do not describe that stack as `O(1)`.

## 4. Comodín: recordar el último asterisco / Wildcard: remember the last star

**ES:** Si se implementa el opcional, esta es una referencia posible de
coincidencia completa. `star` guarda el último `*` y `retry` el final de la
porción que absorbe. Al fallar una comparación se amplía esa porción una
unidad y se vuelve a intentar lo que sigue al `*`. La entrada se valida en
el envoltorio; las comparaciones de `?` y `*` usan la unidad declarada.

**EN:** If the optional operation is implemented, this is one possible
full-match reference. `star` remembers the last `*` and `retry` the end of
the portion it absorbs. When a comparison fails, that portion grows by one
unit and the suffix after `*` is tried again. The wrapper validates input;
`?` and `*` comparisons use the declared unit.

```pseudocode
wildcard_full(text, pattern)
    if text is null or pattern is null: throw invalid_input
    i = 0
    j = 0
    star = -1
    retry = 0
    while i < size(text)
        if j < size(pattern) and
           (pattern[j] == '?' or (pattern[j] != '*' and pattern[j] == text[i]))
            i = i + 1
            j = j + 1
        else if j < size(pattern) and pattern[j] == '*'
            star = j
            j = j + 1
            retry = i
        else if star != -1
            retry = retry + 1
            i = retry
            j = star + 1
        else
            return false
    while j < size(pattern) and pattern[j] == '*'
        j = j + 1
    return j == size(pattern)
```

**ES:** Los asteriscos finales pueden representar cero unidades; cualquier
otro patrón restante impide la coincidencia. El reintento puede volver a
comparar unidades: con acceso constante, una cota general es
`O(nm + n + m)` tiempo y `O(1)` auxiliar. Una tabla de programación dinámica
es otra estrategia opcional y debe declarar su propio espacio y coste. No se
requieren ambas.

**EN:** Trailing stars can represent zero units; any other remaining pattern
prevents a match. Retry may compare units again: with constant-time access, a
general bound is `O(nm + n + m)` time and `O(1)` auxiliary space. A dynamic
programming table is another optional strategy and must state its own space
and time. Both are not required.

## 5. Validación / Validation

**ES:** Prueba blanco interior, signos, diferencias de caja, vacío y ambas
posiciones del error no ASCII. Comprueba la primera coincidencia, literalidad,
ausencia y diferencias de índice por unidad. Si hay comodines, incluye
asteriscos consecutivos, coincidencia vacía, retroceso y fallo de
coincidencia completa; cuenta conversiones y costes reales.

**EN:** Test inner whitespace, punctuation, case differences, empty input,
and non-ASCII errors in both positions. Check first match, literal behavior,
absence, and unit-dependent index differences. If wildcards exist, include
consecutive stars, empty matches, backtracking, and full-match failure; count
actual conversions and costs.
