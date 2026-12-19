---
layout: default
title: 12 — String Properties and Naïve Patterns
description: Propiedades de cadenas y patrones explícitos / String properties and explicit patterns
nav_order: 2
parent: Procesamiento Contiguo / Contiguous Processing
grand_parent: Core
---

# 🚀 12 — String Properties and Naïve Patterns

> [← Volver a 11_Transformations](11_Transformations.md)  
> [↑ Volver a inicio / Back to home](../../index.md)

## 🎯 Objetivo / Objective

| Español | English |
|---|---|
| Reutilizar recorridos de texto para comprobar simetría y frecuencias, y buscar patrones literalmente antes de estudiar tablas de salto. Distinguir la normalización de propiedades del texto de la búsqueda exacta. | Reuse text traversals to check symmetry and frequencies, and search for literal patterns before studying skip tables. Distinguish property normalization from exact search. |

## 🧭 Cómo leer este módulo / How to read this module

**ES:** Parte de los recorridos y la clasificación ASCII de
[`11_Transformations.md`](11_Transformations.md). Las trazas explican las
decisiones; la especificación fija los resultados y la
[guía](../../implementations/12_Patterns.md) compara variantes y adaptaciones.
`naive_find` será el oráculo del módulo 13. Este módulo está planificado:
no se atribuyen implementaciones ni resultados de pruebas a los lenguajes.

**EN:** Start with the traversals and ASCII classification in
[`11_Transformations.md`](11_Transformations.md). The traces explain the
decisions; the specification fixes results and the
[guide](../../implementations/12_Patterns.md) compares variants and
adaptations. `naive_find` will be the oracle for module 13. This module is
planned: no implementations or test results are attributed to languages.

## 🧠 Fundamento teórico y modelo conceptual / Theoretical foundation and conceptual model

### Palíndromo: comparar extremos / Palindrome: compare ends

**ES:** Un palíndromo se lee igual desde ambos extremos. Aquí primero se
ignoran los cuatro blancos acordados y se comparan las letras ASCII sin
distinción de mayúsculas. Los signos y demás unidades **no se eliminan**.
No hace falta crear otra cadena: dos índices saltan blancos y comparan las
unidades restantes.

**EN:** A palindrome reads the same from both ends. Here the four agreed
whitespace characters are ignored and ASCII letters are compared
case-insensitively. Punctuation and other units are **not removed**. No second
string is needed: two indices skip whitespace and compare the remaining
units.

```text
"A b b a"  ->  a b b a
                 ^   ^     a == a
                   ^ ^     b == b
                         -> true
"a!a?"     ->  a ! a ?  -> false: a != ?
```

**ES:** Antes de cada comparación, los extremos exteriores ya coinciden tras
la normalización; si hay diferencia, no hay simetría. Ambos índices avanzan
hacia el centro, por lo que terminan al cruzarse.

**EN:** Before each comparison, the outside ends already match after
normalization; a difference disproves symmetry. Both indices move toward the
center, so they terminate when they cross.

### Anagrama: contar sin ordenar / Anagram: count without sorting

**ES:** Dos textos son anagramas cuando, después de la misma normalización,
cada símbolo aparece el mismo número de veces. Para ASCII se usa una
secuencia de 128 contadores: se incrementa para el primero y se decrementa
para el segundo. Si todos terminan en cero, las frecuencias coinciden.

**EN:** Two texts are anagrams when, after the same normalization, each
symbol appears the same number of times. For ASCII, use a sequence of 128
counters: increment for the first text and decrement for the second. If all
end at zero, frequencies match.

```text
"A b a" -> a b a       a: +2   b: +1
"B a a" -> b a a       a: -2   b: -1
                         a:  0   b:  0   -> true
```

**ES:** Los contadores representan la diferencia de frecuencias de las
unidades ya procesadas. Cada paso consume una unidad y la comprobación final
recorre un alfabeto finito. No se usa un mapa ni se ordenan los textos.

**EN:** Counters represent the frequency difference of processed units.
Each step consumes one unit and the final check scans a finite alphabet.
No map is used and the texts are not sorted.

### Búsqueda ingenua: desplazar una ventana / Naïve search: shift a window

**ES:** Se compara el patrón con cada posición posible, de izquierda a
derecha. Al primer desacuerdo se descarta esa posición, no todo el texto.
Si se consumen todas las unidades del patrón, se devuelve el inicio de la
primera coincidencia. Esta búsqueda es **literal**: no elimina blancos ni
cambia la caja.

**EN:** Compare the pattern with each possible position, left to right. At
the first mismatch, discard that position, not the whole text. If every
pattern unit matches, return the start of the first match. This search is
**literal**: it neither removes whitespace nor changes case.

```text
texto / text:      A B A B A C
índice / index:    0 1 2 3 4 5
patrón / pattern:  A B A C      -> falla al final / last unit differs
                     A B A C    -> falla al inicio / first unit differs
                       A B A C  -> coincide / matches: 2
```

**ES:** Todas las posiciones anteriores ya se descartaron; por eso la
primera coincidencia hallada es la primera del texto. Cada intento termina al
coincidir, fallar o acabar el patrón, y la ventana avanza hasta el último
inicio posible.

**EN:** All previous positions have already been discarded, so the first
match found is the first in the text. Each attempt ends on a match, mismatch,
or end of pattern, and the window advances through the last possible start.

### Costes y supuestos / Costs and assumptions

**ES:** Sean `n` y `m` los tamaños en unidades de los textos de entrada, y
`k = 128` el tamaño del alfabeto ASCII. Con índices y actualización de
contadores `O(1)`:

| Operación / Operation | Tiempo en peor caso / Worst-case time | Espacio auxiliar / Auxiliary space |
|---|---|---|
| `is_palindrome` | `O(n)` | `O(1)` sin copia / without copying |
| `are_anagrams` | `O(n + m + k)` | `O(k)` |
| `naive_find`, `1 <= m <= n` | `O((n - m + 1) * m)`; por tanto / therefore `O(nm)` | `O(1)` sin copia / without copying |
| `matches_wildcard` opcional / optional | Depende de la estrategia / Depends on strategy | Depende de la estrategia / Depends on strategy |

**EN:** Let `n` and `m` be the input sizes in units, and `k = 128` the ASCII
alphabet size. The table assumes `O(1)` indexing and counter updates. The
empty pattern and a pattern longer than the text are handled separately.

**ES:** Un patrón vacío devuelve `0`; si es mayor que el texto, no hay
coincidencia. Conversiones, copias, acceso no constante y pila recursiva
se cuentan aparte; no se atribuye automáticamente el coste de un array
a una lista enlazada.

**EN:** An empty pattern returns `0`; if longer than the text, there is no
match. Count conversions, copies, nonconstant access, and recursion stack
separately; do not automatically attribute array costs to a linked list.

## 📝 Especificación / Specification

### 📋 Enunciado y contrato / Problem statement and contract

**ES:** Implementar `is_palindrome(text)`, `are_anagrams(left, right)` y
`naive_find(text, pattern)` manualmente. Se admite opcionalmente
`matches_wildcard(text, pattern)`. No se delegan estas operaciones a
bibliotecas equivalentes ni a un motor regex.

**EN:** Implement `is_palindrome(text)`, `are_anagrams(left, right)`, and
`naive_find(text, pattern)` manually. `matches_wildcard(text, pattern)` is
optional. Do not delegate these operations to equivalent libraries or a
regex engine.

| Operación / Operation | Resultado / Result |
|---|---|
| `is_palindrome(text)` | Booleano de simetría tras normalizar / Boolean symmetry result after normalization |
| `are_anagrams(left, right)` | Booleano de igualdad de frecuencias tras normalizar; ambos textos deben ser ASCII / Boolean frequency equality after normalization; both texts must be ASCII |
| `naive_find(text, pattern)` | Primer índice base cero de coincidencia literal o indicador de ausencia; patrón vacío: `0` / First zero-based literal match index or absence indicator; empty pattern: `0` |
| `matches_wildcard(text, pattern)` | Opcional: booleano de coincidencia del texto **completo** / Optional: Boolean match of the **entire** text |

### Unidad, normalización y errores / Unit, normalization, and errors

**ES:** Cada lenguaje declara si las unidades de este módulo son puntos de
código, bytes o *code units*, así como la representación y codificación
utilizadas. Los índices devueltos cuentan esas unidades; pueden diferir de
la unidad de puntos de código utilizada por las transformaciones del módulo 11.
El módulo 13 debe usar la misma unidad que `naive_find` al compararlo.

**EN:** Each language declares whether this module's units are code points,
bytes, or code units, as well as the representation and encoding used.
Returned indices count those units; they may differ from the code-point unit
used by module 11 transformations. Module 13 must use the
same unit as `naive_find` when comparing results.

**ES:** Para aplicar las reglas ASCII unidad por unidad, la representación
elegida debe permitir reconocer cada símbolo ASCII en una sola unidad: por
ejemplo, bytes UTF-8 o *code units* UTF-16. Si la representación nativa no
lo permite, se usa y declara una representación equivalente que sí lo haga;
se cuentan la conversión y su memoria, y los índices pertenecen a la
representación declarada. No se trata un byte aislado de UTF-16 como si
fuera necesariamente un carácter ASCII.

**EN:** To apply ASCII rules unit by unit, the chosen representation must
allow each ASCII symbol to be recognized in one unit: for example, UTF-8
bytes or UTF-16 code units. If native representation cannot do so, use and
declare an equivalent representation that can; count conversion time and
memory, and indices belong to the declared representation. Do not treat an
isolated UTF-16 byte as necessarily being an ASCII character.

**ES:** `is_palindrome` y `are_anagrams` ignoran espacio (`U+0020`),
tabulación (`U+0009`), salto de línea (`U+000A`) y retorno de carro
(`U+000D`), y comparan `A`–`Z` como `a`–`z`. No eliminan signos ni otros
blancos, ni aplican cambio de caja Unicode. En `are_anagrams` cualquier
entrada fuera de ASCII produce error, aunque su frecuencia no afectara al
resultado. Se validan **ambas entradas** antes de devolver un booleano.
Dos textos vacíos, o que tras normalizar quedan vacíos, sí son anagramas;
un texto normalizado vacío es palíndromo.

**EN:** `is_palindrome` and `are_anagrams` ignore space (`U+0020`), tab
(`U+0009`), line feed (`U+000A`), and carriage return (`U+000D`), and compare
`A`–`Z` as `a`–`z`. They do not remove punctuation or other whitespace, nor
apply Unicode case mapping. Any non-ASCII input to `are_anagrams` is an error,
even if its frequency would not change the result. Validate **both inputs**
before returning a Boolean. Two empty texts, or texts empty after
normalization, are anagrams; normalized empty text is a palindrome.

**ES:** En un recorrido por bytes o *code units*, una unidad no ASCII se
conserva como unidad, no como grafema. Por ejemplo, un único `"ñ"` es
palíndromo con puntos de código, pero sus dos bytes UTF-8 no son simétricos.
Esta diferencia se documenta y se prueba según la unidad elegida; no se
presenta como comparación de grafemas.

**EN:** In a byte or code-unit traversal, a non-ASCII unit is preserved as a
unit, not as a grapheme. For example, a single `"ñ"` is a palindrome with
code points, but its two UTF-8 bytes are not symmetric. Document and test
this difference according to the chosen unit; do not present it as grapheme
comparison.

**ES:** `naive_find` no normaliza, no interpreta comodines y devuelve la
primera posición. Si no encuentra el patrón, devuelve un indicador
inequívoco que no sea un índice válido. Entradas nulas cuando el lenguaje
las represente y argumentos inválidos producen excepciones idiomáticas de
Fase 2; no se confunden con texto vacío ni con ausencia de coincidencia.
Ninguna operación modifica su entrada.

**EN:** `naive_find` does not normalize or interpret wildcards and returns
the first position. If the pattern is absent, it returns an unambiguous
indicator that is not a valid index. Null input when representable and
invalid arguments produce idiomatic Phase 2 exceptions; they are not
confused with empty text or absence of a match. No operation mutates input.

### Comodines opcionales / Optional wildcards

**ES:** `?` coincide con exactamente una unidad y `*` con cero o más.
El patrón debe coincidir con **todo** el texto; los demás símbolos se
comparan literalmente, sin normalización. No hay sintaxis de escape: `?` y
`*` en el patrón son siempre comodines. Se declara la estrategia y su coste.
La unidad es la misma que en la búsqueda literal.

**EN:** `?` matches exactly one unit and `*` matches zero or more. The
pattern must match the **entire** text; all other symbols are compared
literally, without normalization. There is no escape syntax: `?` and `*` in
the pattern are always wildcards. Declare the strategy and its cost. The
unit is the same as in literal search.

### Variantes de implementación / Implementation variants

**ES:** La [guía](../../implementations/12_Patterns.md) separa las
alternativas de algoritmo de las adaptaciones por representación y paradigma.
No obliga a implementar variantes adicionales ni modifica el contrato.

**EN:** The [guide](../../implementations/12_Patterns.md) separates
algorithmic alternatives from representation and paradigm adaptations. It
does not require extra variants or modify the contract.

### Pseudocódigo / Pseudocode

**ES:** Referencia con índices base cero y extremos inclusivos. `lower_ascii`
solo transforma letras ASCII; `ascii_code` devuelve el valor `0..127` de
una unidad ASCII o
indica error. La representación debe permitir identificar esos símbolos
aunque su codificación interna difiera. El indicador `not_found` no es un
índice válido; los índices del esquema son enteros matemáticos.

**EN:** Reference with zero-based indices and inclusive ends. `lower_ascii`
changes only ASCII letters; `ascii_code` returns an ASCII unit's value `0..127` or
signals an error. The representation must identify those symbols even if its
internal encoding differs. `not_found` is not a valid index; sketch indices
are mathematical integers.

```pseudocode
container patterns
    .- is_palindrome(text)
        if text is null: throw invalid_input
        left = 0
        right = size(text) - 1
        while left < right
            while left < right and is_blank(text[left])
                left = left + 1
            while left < right and is_blank(text[right])
                right = right - 1
            if lower_ascii(text[left]) != lower_ascii(text[right])
                return false
            left = left + 1
            right = right - 1
        return true

    .- are_anagrams(left, right)
        if left is null or right is null: throw invalid_input
        count = sequence(128, 0)
        for unit in left
            code = ascii_code(unit)       # error si no es ASCII / if non-ASCII
            if not is_blank(unit)
                count[lower_ascii(code)] = count[lower_ascii(code)] + 1
        for unit in right
            code = ascii_code(unit)       # error si no es ASCII / if non-ASCII
            if not is_blank(unit)
                count[lower_ascii(code)] = count[lower_ascii(code)] - 1
        for value in count
            if value != 0: return false
        return true

    .- naive_find(text, pattern)
        if text is null or pattern is null: throw invalid_input
        n = size(text)
        m = size(pattern)
        if m == 0: return 0
        if m > n: return not_found
        for start = 0 to n - m
            matched = 0
            while matched < m and text[start + matched] == pattern[matched]
                matched = matched + 1
            if matched == m: return start
        return not_found
end container
```

**ES:** `is_blank` usa exactamente los cuatro blancos indicados.
`lower_ascii` compara valores equivalentes a ASCII y conserva las demás
unidades; en la tabla de conteos opera sobre el código numérico ASCII.
Las cuentas admiten diferencias negativas sin desbordar para la entrada
representable. Los rangos vacíos no ejecutan el cuerpo y se evita el
subdesbordamiento al traducir `size(text) - 1`.

**EN:** `is_blank` uses exactly the four specified whitespace characters.
`lower_ascii` compares ASCII-equivalent values and preserves other units; in
the count table it operates on numeric ASCII codes. Counts support negative
differences without overflow for representable input. Empty ranges execute no
body, and translation avoids underflow in `size(text) - 1`.

## 🧪 Casos de prueba / Test Cases

| Caso / Case | Entrada / Input | Resultado / Result |
|---|---|---|
| Simetría normalizada / Normalized symmetry | `is_palindrome("A b b a")` | `true` |
| Signos conservados / Preserved punctuation | `is_palindrome("a!a?")` | `false` |
| Vacío tras normalizar / Empty after normalization | `is_palindrome(" \t\n\r")` | `true` |
| Unidad no ASCII / Non-ASCII unit | `is_palindrome("ñ")` | `true` por punto de código; `false` para bytes UTF-8 / `true` by code point; `false` for UTF-8 bytes |
| Frecuencias / Frequencies | `are_anagrams("A b a", "B a a")` | `true` |
| Frecuencias distintas / Different frequencies | `are_anagrams("aab", "abb")` | `false` |
| Longitudes distintas / Different lengths | `are_anagrams("ab", "abc")` | `false` |
| Vacío / Empty | `are_anagrams("", " \n")` | `true` |
| Blanco no incluido / Excluded whitespace | `are_anagrams("a\u000B", "a")` | `false` |
| Cero interno / Embedded zero | `are_anagrams("a\u0000", "\u0000a")`, `naive_find("a\u0000b", "\u0000")` | `true`, `1` |
| Fuera de ASCII / Outside ASCII | `are_anagrams("a", "ñ")` y / and `are_anagrams("ñ", "a")` | Excepción idiomática en ambos / Idiomatic exception in both |
| Validación de ambas entradas / Both inputs validated | `are_anagrams("aaa", "bñ")` | Excepción, no `false` / Exception, not `false` |
| Primera coincidencia / First match | `naive_find("ABABAC", "ABAC")`, `naive_find("aaaa", "aa")` | `2`, `0` |
| Inicio y final / Start and end | `naive_find("abc", "ab")`, `naive_find("abc", "bc")` | `0`, `1` |
| Literal / Literal | `naive_find("Ab c", "ab")`, `naive_find("a*b", "*")` | Indicador de ausencia, `1` / Absence indicator, `1` |
| Vacío y mayor / Empty and longer | `naive_find("", "")`, `naive_find("a", "ab")` | `0`, indicador de ausencia / absence indicator |
| Índice por unidad / Index by unit | `naive_find("ñx", "x")` | `1` por puntos de código; `2` por bytes UTF-8 / `1` by code point; `2` by UTF-8 bytes |
| Entrada nula / Null input | `null`, si es representable / if representable | Excepción idiomática / Idiomatic exception |
| Comodín opcional / Optional wildcard | `matches_wildcard("abc", "a*c")`, `matches_wildcard("", "*")` | `true`, `true` |
| Coincidencia completa / Full match | `matches_wildcard("abc", "b")`, `matches_wildcard("", "?")` | `false`, `false` |
| Una unidad / One unit | `matches_wildcard("abc", "a?c")`, `matches_wildcard("ac", "a?c")` | `true`, `false` |

## ✅ Criterios de aceptación / Acceptance Criteria

- [ ] **ES:** Palíndromos y anagramas aplican la normalización acordada; anagramas rechaza cualquiera de sus entradas no ASCII y usa contadores indexables, sin mapas ni ordenamiento.
      **EN:** Palindromes and anagrams use the agreed normalization; anagrams rejects either non-ASCII input and uses indexable counters, without maps or sorting.
- [ ] **ES:** La búsqueda ingenua devuelve la primera coincidencia literal y sirve de oráculo al módulo 13 con la misma unidad.
      **EN:** Naïve search returns the first literal match and serves as module 13's oracle with the same unit.
- [ ] **ES:** Se prueban límites, errores, ausencia, casos por unidad y conservación de la entrada; si hay comodines, se prueban sus reglas de coincidencia completa.
      **EN:** Boundaries, errors, absence, unit-specific cases, and unchanged input are tested; if wildcards exist, their full-match rules are tested.
- [ ] **ES:** El README documenta unidad, codificación, indicador, costes reales y adaptaciones idiomáticas.
      **EN:** The README documents unit, encoding, indicator, actual costs, and idiomatic adaptations.

## 📂 Ubicación esperada / Expected Location

```text
{language}/core/text/patterns/
├── src/
├── test/
└── README.md
```

**ES:** El árbol es ilustrativo; código y pruebas permanecen separados y los
nombres concretos siguen las convenciones del lenguaje.

**EN:** The tree is illustrative; source and tests remain separate and
concrete names follow language conventions.

## 📚 Referencias / References

| Fuente / Source | Aporte / Contribution |
|---|---|
| Cormen, Leiserson, Rivest & Stein, *Introduction to Algorithms*, 3.ª ed., §32.1, MIT Press, 2009 | Búsqueda ingenua por desplazamientos y análisis / Naïve search by shifts and analysis |
| [RFC 20, ASCII format for network interchange](https://www.rfc-editor.org/rfc/rfc20.html) | Alfabeto ASCII y códigos / ASCII alphabet and codes |
| [Unicode Standard, capítulo / chapter 3](https://www.unicode.org/versions/Unicode16.0.0/core-spec/chapter-3/) | Puntos de código y unidades de codificación / Code points and encoding units |
| [Guía de implementación / Implementation guide](../../implementations/12_Patterns.md) | Variantes y adaptaciones / Variants and adaptations |

## ▶️ Siguiente / Next

👉 Sigue con [`13_Substr.md`](13_Substr.md).  
👉 Continue with [`13_Substr.md`](13_Substr.md).
