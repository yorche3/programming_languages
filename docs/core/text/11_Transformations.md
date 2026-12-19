---
layout: default
title: 11 — String Transformations
description: Puntos de código Unicode y transformaciones manuales / Unicode code points and manual transformations
nav_order: 1
parent: Procesamiento Contiguo / Contiguous Processing
grand_parent: Core
---

# 🚀 11 — String Transformations

> [← Volver a Algorithms Pure](../algorithms/10_Searching.md)
> [↑ Volver a inicio / Back to home](../../index.md)

## 🎯 Objetivo / Objective

| Español | English |
|---------|---------|
| Comprender la diferencia entre representación y puntos de código, y construir transformaciones mediante recorridos y buffers explícitos. El resultado debe ser texto Unicode válido; la clasificación de letras y blancos de este módulo se limita a ASCII. | Understand the distinction between representation and code points, and build transformations through explicit traversals and buffers. The result must be valid Unicode text; this module's letter and whitespace classification is limited to ASCII. |

## 🧭 Cómo leer este módulo / How to read this module

**ES:** Primero se distingue la codificación de la unidad sobre la que opera
el contrato. Después se recorren los puntos de código para transformar texto
sin usar funciones de biblioteca que ya hagan la transformación pedida.
El módulo está pendiente de refactorización; esta especificación no afirma
que exista una implementación homologada. La [guía de implementación](../../implementations/11_Transformations.md)
compara recorridos y representaciones sin añadir requisitos.

**EN:** First distinguish the encoding from the unit used by the contract.
Then traverse code points to transform text without library functions that
already perform the requested transformation. The module is awaiting
refactoring; this specification does not claim a standardized implementation.
The [implementation guide](../../implementations/11_Transformations.md)
compares traversals and representations without adding requirements.

## 🧠 Fundamento teórico y modelo conceptual / Theoretical foundation and conceptual model

### Representación y recorridos / Representation and traversals

**ES:** Un mismo texto puede representarse con distinto número de bytes o
unidades de código. Por ejemplo, `😀` es un punto de código, cuatro bytes
en UTF-8 y dos unidades de código en UTF-16. Invertir esas unidades de
codificación por separado podría romper el texto; aquí se invierte la
secuencia de **puntos de código**, no sus bytes ni sus mitades UTF-16.

**EN:** The same text can occupy different numbers of bytes or code units.
For example, `😀` is one code point, four UTF-8 bytes, and two UTF-16 code
units. Reversing those encoding units independently could break the text;
here the sequence of **code points** is reversed, not its bytes or UTF-16
halves.

```text
texto / text:          a    😀    ñ
puntos / code points: [a]  [😀]  [ñ]
reverse:              [ñ]  [😀]  [a]  ->  "ñ😀a"

capitalize: "  hOLA MUNDO"
             ..^............  primera letra / first letter -> H
             ..HOLA MUNDO     resto ASCII / remaining ASCII -> "  Hola mundo"
```

**ES:** Punto de código no equivale necesariamente a carácter percibido. En
`"e\u0301"`, la `e` y el acento combinante son dos puntos de código;
`reverse` produce `"\u0301e"`, sin prometer conservar grafemas ni normalizar.
La letra precompuesta `"é"` es un único punto de código.

**EN:** A code point is not necessarily a user-perceived character. In
`"e\u0301"`, `e` and the combining accent are two code points; `reverse`
returns `"\u0301e"`, without promising to preserve graphemes or normalize.
The precomposed letter `"é"` is one code point.

### Ventanas, estado e invariantes / Windows, state, and invariants

**ES:** `trim` reduce una ventana: en `"\t a b \n"` descarta los blancos
de ambos extremos y conserva el espacio interior. En cambio,
`remove_blank_chars` examina también el interior y produce `"ab"`.
`capitalize` recuerda si ya vio una letra ASCII: las unidades anteriores se
conservan, esa primera letra pasa a mayúscula y las letras posteriores a
minúscula. Padding compara el número de puntos de código con `width`, no el
número de bytes ni el ancho visual de pantalla.

**EN:** `trim` narrows a window: in `"\t a b \n"` it discards whitespace at
both ends and keeps the inner space. In contrast, `remove_blank_chars` also
examines the interior and produces `"ab"`. `capitalize` remembers whether
it has seen an ASCII letter: earlier units are preserved, that first letter
becomes uppercase, and subsequent letters become lowercase. Padding compares
the number of code points with `width`, not the number of bytes or display
columns.

| Operación / Operation | Invariante y terminación / Invariant and termination |
|---|---|
| `reverse` | La salida contiene, en orden inverso, los puntos ya visitados desde el final; el índice disminuye hasta cero. / Output contains the points visited from the end in reverse order; the index decreases to zero. |
| `trim` | Solo se han descartado blancos en los extremos; cada paso reduce la ventana hasta encontrar contenido o vaciarla. / Only edge whitespace has been discarded; each step shrinks the window until content is found or it is empty. |
| `capitalize`, caja / case | El buffer contiene la transformación del prefijo procesado; el recorrido avanza un punto cada vez y termina al agotarlo. / The buffer contains the transformed processed prefix; traversal advances one point at a time until exhausted. |
| Padding | El contenido se conserva y se añaden exactamente `max(0, width - n)` espacios; cada paso reduce los espacios pendientes. / Content is preserved and exactly `max(0, width - n)` spaces are added; each step reduces the remaining spaces. |
| `remove_blank_chars` | El buffer contiene los puntos no blancos del prefijo en su orden original; el recorrido termina al consumir la entrada. / The buffer contains non-whitespace points of the prefix in original order; traversal ends when input is consumed. |

## 📝 Especificación / Specification

**ES:** Implementar manualmente `reverse`, `trim`, `capitalize`, `to_uppercase`, `to_lowercase`, `pad_left`, `pad_right` y `remove_blank_chars`. Se permite el buffer contiguo nativo para **construir la salida**, pero no una función de biblioteca que realice la transformación objetivo.

**EN:** Implement manually `reverse`, `trim`, `capitalize`, `to_uppercase`, `to_lowercase`, `pad_left`, `pad_right` and `remove_blank_chars`. The native contiguous buffer is allowed to **build the output**, but not a library function performing the target transformation.

| Operación / Operation | Concepto reforzado / Concept reinforced | Contrato / Contract |
|-----------|-------------------|----------|
| `reverse(text)` | Extremos y buffer<br>Ends and buffer | Invierte los puntos de código<br>Reverses code points |
| `trim(text)` | Límites de ventana<br>Window bounds | Elimina los blancos definidos solo en los extremos<br>Removes defined whitespace only at the ends |
| `capitalize(text)` | Clasificación y estado<br>Classification and state | Primera letra ASCII en mayúscula y letras ASCII restantes en minúscula; los demás puntos no cambian<br>First ASCII letter uppercase and remaining ASCII letters lowercase; other code points are unchanged |
| `to_uppercase(text)` / `to_lowercase(text)` | Recorrido lineal<br>Linear traversal | Cambia únicamente las letras ASCII de caja opuesta<br>Changes only ASCII letters of the opposite case |
| `pad_left(text, width)` / `pad_right(text, width)` | Tamaño y buffer<br>Size and buffer | Añade espacios ASCII hasta el ancho en puntos de código; si ya lo alcanza, conserva el contenido<br>Adds ASCII spaces up to the width in code points; if already reached, preserves the content |
| `remove_blank_chars(text)` | Filtrado<br>Filtering | Elimina todos los blancos definidos, incluidos los internos<br>Removes all defined whitespace, including internal whitespace |

### 🧱 Unidad indexada y política de texto / Indexed unit and text policy

**ES:** La unidad observable es el **punto de código Unicode válido** (valor
escalar, sin sustitutos aislados), independientemente de cómo se almacene la
cadena. Las entradas y salidas son texto válido; el README explica la
codificación, el recorrido y cualquier conversión necesaria. Se puede usar
la biblioteca estándar para decodificar, codificar o iterar puntos de código,
pero no para realizar la transformación solicitada. No se presupone acceso
aleatorio de coste constante en una cadena nativa.

**EN:** The observable unit is a **valid Unicode code point** (a scalar value,
with no isolated surrogates), independently of string storage. Inputs and
outputs are valid text; the README explains encoding, traversal, and any
necessary conversion. The standard library may decode, encode, or iterate
code points, but may not perform the requested transformation. Constant-time
random access in a native string is not assumed.

**ES:** Las letras son `A`–`Z` y `a`–`z`. Los blancos son exactamente
espacio (`U+0020`), tabulación (`U+0009`), salto de línea (`U+000A`) y retorno
de carro (`U+000D`). Otros puntos de código, incluido el espacio no separable,
no se clasifican como letras ni blancos para estas operaciones y se conservan
salvo que `reverse` cambie su posición. No se promete cambio de caja Unicode,
plegado de caso, normalización ni tratamiento de grafemas.

**EN:** Letters are `A`–`Z` and `a`–`z`. Whitespace is exactly space
(`U+0020`), tab (`U+0009`), line feed (`U+000A`), and carriage return
(`U+000D`). Other code points, including non-breaking space, are not treated
as letters or whitespace by these operations and are preserved except when
`reverse` changes their position. Unicode case mapping, case folding,
normalization, and grapheme handling are not promised.

**ES:** Entradas nulas cuando el lenguaje pueda representarlas, texto mal
formado y anchos negativos son inválidos y producen una excepción idiomática
de Fase 2; no se sustituyen silenciosamente. La cadena vacía es válida:
con `width > 0`, las operaciones de padding producen esa cantidad de espacios.
Las operaciones no modifican el contenido de entrada. El punto de código
`U+0000` también es válido: una representación terminada en cero necesita
longitud explícita u otra solución que no lo trunque.

**EN:** Null inputs where the language can represent them, malformed text,
and negative widths are invalid and produce an idiomatic Phase 2 exception;
they are not silently substituted. The empty string is valid: with
`width > 0`, padding produces that many spaces. Operations do not mutate the
input content. Code point `U+0000` is valid too: a zero-terminated
representation needs an explicit length or another solution that does not
truncate it.

### 🔀 Adaptación idiomática / Idiomatic adaptation

**ES:** La representación es idiomática: cadena nativa, secuencia de puntos
de código, buffer de bytes con codificación explícita u otra equivalente.
Si el lenguaje indexa bytes o *code units*, se recorren o convierten sin
dividir puntos de código; los casos no ASCII no se eliminan por esa razón.
Cada adaptación, junto con su coste, se declara en el README según
[`AGENT_Template.md`](../../AGENT_Template.md).

**EN:** Representation is idiomatic: native string, code-point sequence,
byte buffer with explicit encoding, or an equivalent form. If the language
indexes bytes or code units, traverse or convert them without splitting code
points; non-ASCII cases are not dropped for that reason. Each adaptation and
its cost are declared in the README per
[`AGENT_Template.md`](../../AGENT_Template.md).

### Coste de los recorridos / Traversal cost

**ES:** Sea `n` el número de puntos de código y `p = max(0, width - n)`.
Con recorrido lineal de la codificación y construcción amortizada lineal,
`reverse`, `trim`, cambios de caja y filtrado cuestan `O(n)` tiempo;
padding cuesta `O(n + p)`. Un buffer nuevo de salida puede ocupar `O(n)` o
`O(n + p)` respectivamente. Convertir a una secuencia indexable, copiarla
o usar concatenaciones repetidas tiene costes propios: se cuentan y no se
presume que indexar una cadena nativa sea `O(1)`.

**EN:** Let `n` be the number of code points and `p = max(0, width - n)`.
With linear traversal of the encoding and amortized linear construction,
`reverse`, `trim`, case changes, and filtering take `O(n)` time; padding
takes `O(n + p)`. A new output buffer may occupy `O(n)` or `O(n + p)`
respectively. Conversion to an indexable sequence, copies, and repeated
concatenation have their own costs: count them and do not assume native
string indexing is `O(1)`.

### Variantes de implementación / Implementation variants

**ES:** La [guía](../../implementations/11_Transformations.md) distingue
alternativas de recorrido de las adaptaciones por representación y paradigma.
Todas las opciones válidas preservan el contrato de puntos de código, entrada
intacta y clasificación ASCII. Los esquemas no obligan a implementar varias.

**EN:** The [guide](../../implementations/11_Transformations.md) distinguishes
traversal alternatives from representation and paradigm adaptations. All
valid options preserve the code-point, unchanged-input, and ASCII
classification contract. The sketches do not require multiple implementations.

### Pseudocódigo / Pseudocode

**ES:** Referencia conceptual con una secuencia indexable de puntos de código
y buffer nuevo. `decode_strict` valida la entrada y rechaza codificaciones mal
formadas; `encode` construye texto válido sin truncar `U+0000`. Son operaciones
de representación, no transformaciones de biblioteca. Las adaptaciones
funcionales o de recorrido directo pueden expresarse sin este array temporal.

**EN:** Conceptual reference using an indexable code-point sequence and a new
buffer. `decode_strict` validates input and rejects malformed encodings;
`encode` builds valid text without truncating `U+0000`. These are representation
operations, not library transformations. Functional or direct-traversal
adaptations may be expressed without this temporary array.

```pseudocode
container transformations
    .- points(text)
        if text is null: throw invalid_input
        return decode_strict(text)     # error si / if malformed

    .- is_blank(c)
        return c == U+0020 or c == U+0009 or c == U+000A or c == U+000D

    .- upper_ascii(c)
        if 'a' <= c <= 'z': return code_point(value(c) - 32)
        return c

    .- lower_ascii(c)
        if 'A' <= c <= 'Z': return code_point(value(c) + 32)
        return c

    .- reverse(text)
        input = points(text)
        output = empty buffer
        for i = size(input) - 1 down to 0
            append(output, input[i])
        return encode(output)

    .- trim(text)
        input = points(text)
        first = 0
        end = size(input)              # límite exclusivo / exclusive end
        while first < end and is_blank(input[first])
            first = first + 1
        while end > first and is_blank(input[end - 1])
            end = end - 1
        output = empty buffer
        for i = first to end - 1
            append(output, input[i])
        return encode(output)

    .- capitalize(text)
        input = points(text)
        output = empty buffer
        seen_letter = false
        for c in input
            if ('A' <= c <= 'Z') or ('a' <= c <= 'z')
                if not seen_letter
                    append(output, upper_ascii(c))
                    seen_letter = true
                else
                    append(output, lower_ascii(c))
            else
                append(output, c)
        return encode(output)

    .- to_uppercase(text)
        input = points(text)
        output = empty buffer
        for c in input
            append(output, upper_ascii(c))
        return encode(output)

    .- to_lowercase(text)
        input = points(text)
        output = empty buffer
        for c in input
            append(output, lower_ascii(c))
        return encode(output)

    .- pad_left(text, width)
        if width < 0: throw invalid_width
        input = points(text)
        output = empty buffer
        for i = 1 to max(0, width - size(input))
            append(output, U+0020)
        for c in input
            append(output, c)
        return encode(output)

    .- pad_right(text, width)
        if width < 0: throw invalid_width
        input = points(text)
        output = empty buffer
        for c in input
            append(output, c)
        for i = 1 to max(0, width - size(input))
            append(output, U+0020)
        return encode(output)

    .- remove_blank_chars(text)
        input = points(text)
        output = empty buffer
        for c in input
            if not is_blank(c): append(output, c)
        return encode(output)
end container
```

**ES:** Los índices del pseudocódigo son enteros matemáticos y los intervalos
de bucle vacíos no ejecutan el cuerpo; evita el subdesbordamiento al traducir
`size(input) - 1`. Los rangos ASCII se comparan como valores Unicode;
`value` y `code_point` convierten
entre valor escalar y punto de código. La validación no debe reemplazar datos
incorrectos silenciosamente.

**EN:** Pseudocode indices are mathematical integers and empty loop ranges
execute no body; avoid underflow when translating `size(input) - 1`. ASCII
ranges are compared as Unicode values; `value` and `code_point` convert
between scalar value and code point. Validation must not silently replace
invalid data.

## 🧪 Casos de prueba / Test Cases

**ES:** Cada operación se prueba por separado. Los escapes representan puntos
de código, no texto literal con barra invertida. Se comprueba también que la
entrada no cambie, incluso si su representación es mutable.

**EN:** Test each operation separately. Escapes represent code points, not
literal text containing a backslash. Also check that the input is unchanged,
including when its representation is mutable.

| Caso / Case | Entrada / Input | Qué comprueba / What it checks |
|---|---|---|
| Inversión / Reverse | `reverse("a😀ñ")` | `"ñ😀a"`; entrada intacta / input unchanged |
| Grafema combinado / Combining grapheme | `reverse("e\u0301")` | `"\u0301e"` |
| Blanco en extremos / Edge whitespace | `trim("\t a b \n")` | `"a b"` |
| Filtrado / Filtering | `remove_blank_chars("\t a b \n")` | `"ab"` |
| Blancos excluidos / Excluded whitespace | `trim("\u00A0a\u00A0")`, `remove_blank_chars("\u000Ba\u000B")` | `"\u00A0a\u00A0"`, `"\u000Ba\u000B"` |
| Capitalización / Capitalization | `capitalize("  hOLA MUNDO")` | `"  Hola mundo"` |
| Sin letras ASCII / No ASCII letters | `capitalize("ñ 123")` | `"ñ 123"` |
| Caja ASCII / ASCII case | `to_uppercase("aZñ")`, `to_lowercase("AzÑ")` | `"AZñ"`, `"azÑ"` |
| Ancho menor o igual / Smaller or equal width | `pad_left("a😀", 1)`, `pad_right("a😀", 2)` | `"a😀"`, `"a😀"` |
| Ancho mayor / Larger width | `pad_left("a😀", 4)`, `pad_right("a😀", 4)` | `"  a😀"`, `"a😀  "` |
| Vacío / Empty | `reverse("")`, `pad_left("", 2)` | `""`, `"  "` |
| Cero interno / Embedded zero | `reverse("a\u0000b")` | `"b\u0000a"` |
| Entrada inválida / Invalid input | `null` si es representable; texto mal formado / `null` if representable; malformed text | Excepción idiomática / Idiomatic exception |
| Ancho inválido / Invalid width | `pad_left("abc", -1)` | Excepción idiomática / Idiomatic exception |

## ✅ Criterios de aceptación / Acceptance Criteria

- [ ] **ES:** Cada lenguaje conserva el contrato de puntos de código y documenta representación, codificación, conversiones y costes.
      **EN:** Each language preserves the code-point contract and documents representation, encoding, conversions, and costs.
- [ ] **ES:** Las transformaciones objetivo no llaman a su equivalente de biblioteca.
      **EN:** The target transformations do not call their library equivalent.
- [ ] **ES:** Se prueban entradas válidas ASCII y Unicode, blancos incluidos y excluidos, y excepciones para entrada o ancho inválido.
      **EN:** Valid ASCII and Unicode inputs, included and excluded whitespace, and exceptions for invalid input or width are tested.
- [ ] **ES:** Se prueba una construcción con **buffer de salida** explícito y que la entrada no se muta.
      **EN:** A build with an explicit **output buffer** is tested, and the input is not mutated.
- [ ] **ES:** Cada desviación de representación está declarada en la tabla de *Adaptaciones idiomáticas* del README.
      **EN:** Every representation adaptation is declared in the README's *Idiomatic adaptations* table.
- [ ] **ES:** Código fuente y pruebas permanecen separados en `src/` y `test/`.
      **EN:** Source code and tests remain separated in `src/` and `test/`.

## 📂 Ubicación esperada / Expected Location

```text
{language}/core/text/transformations/
├── src/transformations.ext
└── test/transformations_test.ext
```

## 📚 Referencias / References

- The Unicode Consortium, [*The Unicode Standard*, capítulo / chapter 3](https://www.unicode.org/versions/Unicode16.0.0/core-spec/chapter-3/): puntos de código, valores escalares y codificaciones / code points, scalar values, and encodings.
- The Unicode Consortium, [*Unicode Text Segmentation*, UAX #29](https://www.unicode.org/reports/tr29/): distinción entre puntos de código y grafemas / distinction between code points and graphemes.
- [Guía de implementación / Implementation guide](../../implementations/11_Transformations.md): variantes de recorrido y adaptación / traversal variants and adaptations.

## ▶️ Siguiente / Next

👉 Sigue con [`12_Patterns.md`](12_Patterns.md).  
👉 Continue with [`12_Patterns.md`](12_Patterns.md).
