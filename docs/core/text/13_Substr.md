---
layout: default
title: 13 — Substring Search
description: Búsqueda de subcadenas con tablas auxiliares indexables / Substring search with indexable auxiliary tables
nav_order: 3
parent: Procesamiento Contiguo / Contiguous Processing
grand_parent: Core
---

# 🚀 13 — Substring Search

> [← Volver a 12_Patterns](12_Patterns.md)  
> [↑ Volver a inicio / Back to home](../../index.md)

## 🎯 Objetivo / Objective

| Español | English |
|---|---|
| Pasar de comparar cada inicio desde cero a reutilizar información sobre prefijos. Construir tablas LPS y Z propias, comprender sus invariantes y buscar la primera coincidencia literal en tiempo lineal bajo supuestos explícitos. | Move from comparing every start from scratch to reusing prefix information. Build own LPS and Z tables, understand their invariants, and find the first literal match in linear time under explicit assumptions. |

## 🧭 Cómo leer este módulo / How to read this module

**ES:** Parte de `naive_find` en [`12_Patterns.md`](12_Patterns.md): su
resultado es el oráculo, pero no se vuelve a implementar aquí. Lee primero
LPS y KMP, después la ventana Z y su uso para buscar. La
[guía](../../implementations/13_Substr.md) compara variantes algorítmicas y
adaptaciones de representación. El módulo está planificado; no se atribuyen
implementaciones ni resultados de pruebas a los lenguajes.

**EN:** Start with `naive_find` in [`12_Patterns.md`](12_Patterns.md): its
result is the oracle, but it is not reimplemented here. Read LPS and KMP
first, then the Z window and its use for search. The
[guide](../../implementations/13_Substr.md) compares algorithmic variants and
representation adaptations. The module is planned; no implementations or
test results are attributed to languages.

## 🧠 Fundamento teórico y modelo conceptual / Theoretical foundation and conceptual model

### Prefijos, sufijos y LPS / Prefixes, suffixes, and LPS

**ES:** Un prefijo empieza al inicio de una secuencia y un sufijo termina
al final. Un **prefijo propio** es más corto que la secuencia completa.
`lps[i]` mide el prefijo propio más largo de `pattern[0..i]` que también
es sufijo de ese fragmento. El valor cuenta unidades, no el número de
prefijos posibles.

**EN:** A prefix starts at the beginning of a sequence and a suffix ends at
the end. A **proper prefix** is shorter than the entire sequence. `lps[i]`
is the length of the longest proper prefix of `pattern[0..i]` that is also
a suffix of that fragment. The value counts units, not possible prefixes.

```text
pattern    A  B  A  B  A  C
index      0  1  2  3  4  5
LPS        0  0  1  2  3  0

"ABABA":  prefijo / prefix  ABA
          sufijo / suffix     ABA     -> 3
"ABABAC": C no continúa ni "ABA" ni "A" -> 0
          C continues neither "ABA" nor "A"
```

**ES:** Para el último `C`, se intenta continuar el borde `ABA`; al fallar,
su propio LPS conduce al borde más corto `A`. También falla, y no queda
prefijo no vacío. La tabla evita volver a comparar todos los comienzos.

**EN:** For the final `C`, try extending border `ABA`; on mismatch, its own
LPS leads to the shorter border `A`. That also fails, leaving no nonempty
prefix. The table avoids comparing all starts again.

### KMP: conservar lo que ya coincide / KMP: retain what already matches

**ES:** Mientras se recorre el texto, `matched` es la longitud del prefijo
del patrón que coincide con el sufijo del texto ya examinado. Ante un fallo,
LPS encuentra el siguiente prefijo candidato sin retroceder en el texto.
Si el prefijo completo coincide, el inicio es `i - m`.

**EN:** While traversing the text, `matched` is the length of the pattern
prefix matching the suffix of the text already examined. On mismatch, LPS
finds the next candidate prefix without moving backward in the text. Once
the full prefix matches, the start is `i - m`.

```text
text      A B A B A B C A B A B A B C
index     0 1 2 3 4 5 6
pattern   A B A B C

i = 4: text[4] = A != pattern[4] = C
       matched = 4 -> LPS[3] = 2
i = 4: A == pattern[2] = A -> matched = 3
i = 5: B == pattern[3] = B -> matched = 4
i = 6: C == pattern[4] = C -> matched = 5; i = 7
       primera / first = i - 5 = 2
```

**ES:** Cada descarte conserva un prefijo que también era sufijo de lo ya
comparado. El índice del texto solo avanza; el candidato disminuye mediante
LPS hasta que puede continuar o llega a cero.

**EN:** Each fallback retains a prefix that was also a suffix of the already
compared text. The text index only advances; LPS decreases the candidate until
it can continue or reaches zero.

### Z: reutilizar una ventana / Z: reuse a window

**ES:** Para `i > 0`, `z[i]` es la longitud del prefijo de la secuencia que
coincide con la subsecuencia que empieza en `i`. Una ventana semiabierta
`[left, right)` recuerda una coincidencia ya conocida con el prefijo.
Dentro de ella se reutiliza un valor anterior, limitado por `right`;
después se intenta extender por comparación directa.

**EN:** For `i > 0`, `z[i]` is the length of the sequence prefix matching
the subsequence starting at `i`. A half-open window `[left, right)` remembers
a known match with the prefix. Inside it, reuse a previous value capped at
`right`; then try to extend by direct comparison.

```text
sequence   a  a  b  c  a  a  b
index      0  1  2  3  4  5  6
Z          7  1  0  0  3  1  0

i = 4:     a  a  b  ==  a  a  b    -> z[4] = 3, ventana / window [4, 7)
i = 5:     z[5 - 4] = z[1] = 1     -> reutilizar / reuse 1
```

**ES:** En la ventana, las unidades ya coinciden con el prefijo; reutilizar
solo lo demostrado conserva esa propiedad. Cada `i` avanza y las extensiones
exitosas que requieren nuevas comparaciones empujan el extremo derecho.

**EN:** Within the window, units already match the prefix; reusing only what
is known preserves that property. Each `i` advances, and successful
extensions requiring new comparisons push the right endpoint.

### Buscar con Z sin reservar un carácter / Search with Z without reserving a character

**ES:** Conceptualmente se consulta `pattern + separador + text`. El
separador tiene una **etiqueta propia**, distinta de cualquier unidad del
texto, incluso si se usan todos los valores de un alfabeto finito. No es
un carácter elegido por azar ni un valor numérico especial del dominio.

**EN:** Conceptually inspect `pattern + separator + text`. The separator has
its **own tag**, distinct from every text unit even when all values of a
finite alphabet are used. It is not a randomly selected character or special
numeric value from the domain.

```text
pattern:   A B A
separator: <SEP>                <SEP> != cualquier unidad / any unit
text:      C A B A B A

virtual:   A B A <SEP> C A B A B A
text:                  C A B A B A
text index:            0 1 2 3 4 5
                         ^   ^
                         1   3       coincidencias / matches
```

**ES:** Las comparaciones ordinarias conservan igualdad entre unidades de
patrón y texto; `<SEP>` solo es igual a otro separador. Las posiciones con
`z >= m` después del separador son coincidencias; se devuelve la primera.
La secuencia puede ser una vista virtual o una secuencia etiquetada, sin
modificar las entradas.

**EN:** Ordinary comparisons preserve equality between pattern and text
units; `<SEP>` only equals another separator. Positions with `z >= m` after
the separator are matches; return the first. The sequence may be a virtual
view or a tagged sequence, without changing inputs.

### Costes y supuestos / Costs and assumptions

**ES:** Sean `n = size(text)` y `m = size(pattern)`, en la unidad declarada.
Con igualdad, lectura y escritura indexadas `O(1)` y una vista o construcción
lineal:

| Operación / Operation | Tiempo / Time | Espacio auxiliar / Auxiliary space |
|---|---|---|
| `build_lps(pattern)` | `O(m)` | `O(m)` |
| `kmp_find(text, pattern)` | `O(n + m)` | `O(m)` |
| `z_array(text)` | `O(n)` | `O(n)` |
| `z_find(text, pattern)` | `O(n + m)` | `O(n + m)` |
| Boyer–Moore opcional / optional | Depende de las reglas y representación / Depends on rules and representation | Depende de tablas y alfabeto / Depends on tables and alphabet |

**EN:** Let `n = size(text)` and `m = size(pattern)` in the declared unit.
The table assumes `O(1)` equality and indexed reads/writes, and a linear
view or construction.

**ES:** En LPS y KMP, el avance puede aumentar el candidato solo un número
lineal de veces; los retrocesos lo disminuyen. En Z, la ventana evita repetir
el trabajo conocido y sus extensiones avanzan el límite derecho. Son costes
amortizados, no una garantía de que cada posición requiera una sola
comparación. Copias, conversiones, pila y acceso no constante se cuentan.

**EN:** In LPS and KMP, advancement can increase the candidate only linearly
many times; fallbacks decrease it. In Z, the window avoids repeating known
work and extensions advance the right boundary. These are amortized costs,
not a guarantee that every position needs only one comparison. Count copies,
conversions, stack, and nonconstant access.

## 📝 Especificación / Specification

### 📋 Enunciado y contrato / Problem statement and contract

**ES:** Implementar manualmente `build_lps(pattern)`, `kmp_find(text,
pattern)`, `z_array(text)` y `z_find(text, pattern)`. Se puede añadir
`boyer_moore_find` como extensión; no se requieren todas sus variantes.
No se usan funciones de biblioteca que resuelvan estas operaciones.

**EN:** Manually implement `build_lps(pattern)`, `kmp_find(text, pattern)`,
`z_array(text)`, and `z_find(text, pattern)`. `boyer_moore_find` may be added
as an extension; not all its variants are required. Do not use library
functions that perform these operations.

| Operación / Operation | Resultado / Result |
|---|---|
| `build_lps(pattern)` | Una longitud de prefijo propio por unidad; vacío → `[]` / One proper-prefix length per unit; empty → `[]` |
| `z_array(text)` | Una longitud Z por unidad; vacío → `[]` / One Z length per unit; empty → `[]` |
| `kmp_find`, `z_find` | Primera coincidencia literal base cero o indicador de ausencia; patrón vacío → `0` / First zero-based literal match or absence indicator; empty pattern → `0` |
| `boyer_moore_find` | Opcional: mismo contrato de búsqueda, con reglas y costes declarados / Optional: same search contract, with rules and costs declared |

### Unidad, tablas y errores / Unit, tables, and errors

**ES:** La unidad, representación y codificación son compatibles con
`naive_find` de [`12_Patterns.md`](12_Patterns.md), incluido el significado
del índice y los costes de conversión. Las búsquedas comparan literalmente,
sin normalizar ni interpretar comodines, y no modifican las entradas.

**EN:** Unit, representation, and encoding are compatible with
`naive_find` in [`12_Patterns.md`](12_Patterns.md), including index meaning
and conversion costs. Searches compare literally, without normalization or
wildcard interpretation, and do not mutate inputs.

**ES:** LPS y Z son **secuencias indexables de enteros**, con una posición
por unidad. `lps[i]` es la longitud del mayor prefijo propio que es sufijo
de `pattern[0..i]`. Para `i > 0`, `z[i]` es la longitud máxima coincidente
entre el prefijo y la secuencia desde `i`. En una entrada no vacía, la
referencia usa `z[0] = size(text)`; se acepta `0` en esa posición si se
declara en el README. Para vacío no existe `z[0]`.

**EN:** LPS and Z are **indexable sequences of integers**, with one position
per unit. `lps[i]` is the longest proper prefix that is a suffix of
`pattern[0..i]`. For `i > 0`, `z[i]` is the maximum matching length between
the prefix and the sequence from `i`. For nonempty input, the reference uses
`z[0] = size(text)`; `0` is accepted there if declared in the README. For
empty input there is no `z[0]`.

**ES:** Para `z_find`, el separador etiquetado no pertenece al alfabeto
de entrada y no colisiona con ningún valor, incluido `U+0000` o cualquier
byte. Su representación puede ser una etiqueta o una vista con posición
especial; se documenta. Las tablas LPS y Z siguen siendo secuencias de
enteros, no arrays de arrays. Otras tablas auxiliares, si una variante las
necesita, pueden ser secuencias de secuencias y se documentan aparte.

**EN:** For `z_find`, the tagged separator is outside the input alphabet and
collides with no value, including `U+0000` or any byte. It may be represented
by a tag or a view with a special position; document it. LPS and Z tables
remain integer sequences, not arrays of arrays. Other auxiliary tables, if a
variant needs them, may be sequences of sequences and are documented separately.

**ES:** Si no hay coincidencia se devuelve el indicador inequívoco del
oráculo, no una excepción. Entradas nulas cuando sean representables y
argumentos inválidos producen excepciones idiomáticas de Fase 2. La entrada
vacía es válida; un patrón no vacío más largo que el texto no coincide.

**EN:** No match returns the oracle's unambiguous indicator, not an
exception. Null inputs when representable and invalid arguments produce
idiomatic Phase 2 exceptions. Empty input is valid; a nonempty pattern
longer than the text cannot match.

### Variantes de implementación / Implementation variants

**ES:** La [guía](../../implementations/13_Substr.md) separa las referencias
KMP y Z, sus variantes algorítmicas y las adaptaciones por representación y
paradigma. La extensión Boyer–Moore debe declarar si usa solo carácter malo
u otras reglas; su coste depende de ellas. LCS pertenece a
[`18_Dynamic_Programming.md`](../structures/18_Dynamic_Programming.md), no
a este módulo.

**EN:** The [guide](../../implementations/13_Substr.md) separates KMP and Z
references, their algorithmic variants, and representation and paradigm
adaptations. The Boyer–Moore extension must declare whether it uses only the
bad-character rule or other rules; its cost depends on them. LCS belongs in
[`18_Dynamic_Programming.md`](../structures/18_Dynamic_Programming.md), not
in this module.

### Pseudocódigo / Pseudocode

**ES:** Índices base cero, extremos de ventana Z exclusivos y enteros
matemáticos. `virtual_sequence` ofrece lectura indexada y longitud sobre
patrón, separador etiquetado y texto; no necesita materializar una cadena.
El helper `z_values` acepta esa vista o una secuencia ordinaria; no es una
función de biblioteca.

**EN:** Zero-based indices, exclusive Z-window ends, and mathematical
integers. `virtual_sequence` provides indexed access and length over pattern,
tagged separator, and text; it need not materialize a string. The own
`z_values` helper accepts that view or an ordinary sequence; it is not a
library function.

```pseudocode
container substr
    .- build_lps(pattern)
        if pattern is null: throw invalid_input
        m = size(pattern)
        lps = sequence(m, 0)
        matched = 0
        i = 1
        while i < m
            if pattern[i] == pattern[matched]
                matched = matched + 1
                lps[i] = matched
                i = i + 1
            else if matched > 0
                matched = lps[matched - 1]
            else
                lps[i] = 0
                i = i + 1
        return lps

    .- kmp_find(text, pattern)
        if text is null or pattern is null: throw invalid_input
        n = size(text)
        m = size(pattern)
        if m == 0: return 0
        if m > n: return not_found
        lps = build_lps(pattern)
        i = 0
        matched = 0
        while i < n
            if text[i] == pattern[matched]
                i = i + 1
                matched = matched + 1
                if matched == m: return i - m
            else if matched > 0
                matched = lps[matched - 1]
            else
                i = i + 1
        return not_found

    .- z_array(text)
        if text is null: throw invalid_input
        return z_values(text)

    .- z_values(sequence)
        n = size(sequence)
        z = sequence_of_integers(n, 0)
        if n == 0: return z
        z[0] = n
        left = 0
        right = 0                          # exclusivo / exclusive
        for i = 1 to n - 1
            if i < right
                z[i] = min(right - i, z[i - left])
            while i + z[i] < n and sequence[z[i]] == sequence[i + z[i]]
                z[i] = z[i] + 1
            if i + z[i] > right
                left = i
                right = i + z[i]
        return z

    .- z_find(text, pattern)
        if text is null or pattern is null: throw invalid_input
        n = size(text)
        m = size(pattern)
        if m == 0: return 0
        if m > n: return not_found
        combined = virtual_sequence(pattern, tagged_separator, text)
        z = z_values(combined)
        for i = m + 1 to size(combined) - 1
            if z[i] >= m: return i - (m + 1)
        return not_found
end container
```

**ES:** En `virtual_sequence`, dos valores ordinarios se comparan por su
unidad; el separador no es igual a ninguno de ellos. El nombre `sequence` de
`z_values` es un parámetro, no el constructor de la tabla. Rangos vacíos no
ejecutan el cuerpo; evita desbordamientos en tamaños y sumas al traducirlos.
`not_found` representa el indicador de la API, no un índice válido.

**EN:** In `virtual_sequence`, ordinary values compare by their unit; the
separator equals none of them. `sequence` in `z_values` is a parameter, not
the table constructor. Empty ranges execute no body; avoid overflows in sizes
and sums when translating. `not_found` represents the API indicator, not a
valid index.

## 🧪 Casos de prueba / Test Cases

| Caso / Case | Entrada / Input | Resultado / Result |
|---|---|---|
| LPS con retroceso / LPS fallback | `build_lps("ABABAC")` | `[0, 0, 1, 2, 3, 0]` |
| LPS repetido / Repeated LPS | `build_lps("AAAA")` | `[0, 1, 2, 3]` |
| LPS vacío / Empty LPS | `build_lps("")` | `[]` |
| Ventana Z / Z window | `z_array("aabcaab")` | `[7, 1, 0, 0, 3, 1, 0]`, o `0` en primera posición si se declara / or `0` in the first position if declared |
| Z repetido / Repeated Z | `z_array("AAAAA")` | `[5, 4, 3, 2, 1]`, o `0` en primera posición si se declara / or `0` first if declared |
| Z vacío / Empty Z | `z_array("")` | `[]` |
| Retroceso KMP / KMP fallback | `kmp_find("ABABABCABABABC", "ABABC")` | `2`, igual al oráculo / same as oracle |
| Coincidencia Z / Z match | `z_find("ABABABCABABABC", "ABABC")` | `2`, igual al oráculo / same as oracle |
| Solapamiento / Overlap | `kmp_find("AAAA", "AA")`, `z_find("AAAA", "AA")` | `0`, `0` |
| Literal / Literal | Ambas búsquedas / Both searches: `("a*b", "*")`, `("Ab", "ab")` | `1`, indicador de ausencia / absence indicator |
| Vacío / Empty | Ambas búsquedas / Both searches: `("", "")`, `("abc", "")` | `0`, `0` |
| Mayor o ausente / Longer or absent | Ambas búsquedas / Both searches: `("a", "ab")`, `("xyz", "ab")` | Indicador de ausencia en ambos / Absence indicator in both |
| Separador y cero / Separator and zero | `z_find("a\u0000b", "\u0000")`, `z_find("a#b", "#")` | `1`, `1`; ninguno es separador / neither is separator |
| Alfabeto completo / Full alphabet | Entrada que contenga todos los valores de una representación de bytes, si es representable / Input containing all byte-representation values, if representable | Misma primera coincidencia que el oráculo; sin reservar byte / Same first match as oracle; no reserved byte |
| Índice por unidad / Index by unit | Ambas búsquedas / Both searches: `("ñx", "x")` | `1` por puntos de código; `2` por bytes UTF-8 / `1` by code point; `2` by UTF-8 bytes |
| Entrada nula / Null input | Cada operación con `null`, si es representable / Each operation with `null`, if representable | Excepción idiomática / Idiomatic exception |
| Extensión opcional / Optional extension | Si se implementa, comparar `boyer_moore_find` con el oráculo en los casos anteriores / If implemented, compare `boyer_moore_find` with the oracle on the cases above | Mismo resultado / Same result |

## ✅ Criterios de aceptación / Acceptance Criteria

- [ ] **ES:** LPS y Z se construyen manualmente y sus valores y tamaños se verifican por separado.
      **EN:** LPS and Z are built manually and their values and sizes are tested separately.
- [ ] **ES:** Cada búsqueda devuelve la primera coincidencia literal del oráculo con la misma unidad, incluido patrón vacío y ausencia.
      **EN:** Each search returns the oracle's first literal match with the same unit, including empty pattern and absence.
- [ ] **ES:** `z_find` no reserva un valor posible de la entrada para el separador; se comprueba entrada con alfabeto completo cuando sea representable.
      **EN:** `z_find` does not reserve a possible input value for its separator; full-alphabet input is tested when representable.
- [ ] **ES:** Se documentan unidad, codificación, convención `z[0]`, separador, indicador, costes reales y adaptaciones.
      **EN:** Unit, encoding, `z[0]` convention, separator, indicator, actual costs, and adaptations are documented.
- [ ] **ES:** Código y pruebas permanecen separados; no se usan implementaciones de búsqueda equivalentes de biblioteca.
      **EN:** Source and tests remain separate; equivalent library search implementations are not used.

## 📂 Ubicación esperada / Expected Location

```text
{language}/core/text/substr/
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
| Cormen, Leiserson, Rivest & Stein, *Introduction to Algorithms*, 3.ª ed., cap. 32, MIT Press, 2009 | Búsqueda de patrones, KMP y análisis / Pattern matching, KMP, and analysis |
| Knuth, Morris & Pratt, [*Fast Pattern Matching in Strings*](https://doi.org/10.1137/0206024), 1977 | Fuente original de KMP / Original KMP source |
| Gusfield, [*Algorithms on Strings, Trees, and Sequences*](https://books.google.com/books/about/Algorithms_on_Strings_Trees_and_Sequence.html?id=6dMhAwAAQBAJ), Cambridge University Press, 1997 | Procesamiento de cadenas y algoritmo Z / String processing and the Z algorithm |
| Boyer & Moore, [*A Fast String Searching Algorithm*](https://doi.org/10.1145/359842.359859), 1977 | Fuente de la extensión opcional / Source for the optional extension |
| [Guía de implementación / Implementation guide](../../implementations/13_Substr.md) | Variantes y adaptaciones / Variants and adaptations |

## ▶️ Siguiente / Next

👉 Sigue con [`14_Input_Output.md`](14_Input_Output.md).  
👉 Continue with [`14_Input_Output.md`](14_Input_Output.md).
