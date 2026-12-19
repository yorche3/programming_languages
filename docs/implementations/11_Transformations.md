---
layout: default
title: Guía 11 — String Transformations
nav_exclude: true
---

# 11 — Transformations: recorridos y variantes / Traversals and variants

**ES:** Esta guía complementa la [especificación](../core/text/11_Transformations.md).
Compara caminos que conservan su contrato; no exige implementar todos ni
afirma que existan implementaciones homologadas.

**EN:** This guide complements the [specification](../core/text/11_Transformations.md).
It compares paths preserving its contract; it does not require implementing
them all or claim that standardized implementations exist.

## 1. Referencia y alternativas / Reference and alternatives

| Operación / Operation | Referencia / Baseline | Alternativa / Alternative |
|---|---|---|
| `reverse` | Materializar puntos de código y recorrerlos hacia atrás / Materialize code points and walk backward | Decodificar hacia atrás cuando la representación lo permita, o construir una secuencia invertida mediante inserción al frente / Decode backward where representation permits, or build a reversed sequence by prepending |
| `trim` | Dos límites sobre puntos de código / Two bounds over code points | Recorrido hacia delante con una posición del último punto no blanco; conservar solo la ventana final / Forward traversal tracking the last non-whitespace point; retain only the final window |
| `capitalize` y caja / and case | Recorrido con buffer y estado para la primera letra / Traversal with a buffer and state for the first letter | Recorrido por iterador o recursión con el mismo estado / Iterator or recursion with the same state |
| Padding | Contar puntos y añadir los espacios antes o después / Count code points and add spaces before or after | Dos pasadas sobre la entrada o materialización previa / Two input passes or prior materialization |
| `remove_blank_chars` | Recorrido y buffer de puntos aceptados / Traversal and buffer of accepted points | Reconstrucción funcional con acumulador y una inversión manual / Functional reconstruction with an accumulator and a manual reversal |

**ES:** Las alternativas deben seguir rechazando entradas mal formadas y
preservando la entrada. Una inversión de bytes o *code units* es un
contraejemplo, no una alternativa válida. El soporte de grafemas o de cambio
de caja Unicode no sustituye la política ASCII del contrato.

**EN:** Alternatives must still reject malformed input and preserve the
input. Reversing bytes or code units is a counterexample, not a valid
alternative. Grapheme support or Unicode case mapping does not replace the
contract's ASCII policy.

## 2. Adaptaciones por características / Adaptations by characteristics

**ES:** Las familias de [`PARADIGM_FAMILIES.md`](../ruleset/PARADIGM_FAMILIES.md)
orientan el diseño, pero no garantizan la codificación, el coste de índices ni
la gestión de memoria de un lenguaje concreto. Verifica el tipo y runtime.

**EN:** The families in [`PARADIGM_FAMILIES.md`](../ruleset/PARADIGM_FAMILIES.md)
guide design, but do not guarantee a particular language's encoding, index
cost, or memory management. Check the actual type and runtime.

| Grupo / Group | Opciones y costes que comprobar / Options and costs to check |
|---|---|
| F1–F4, V1 | Un buffer mutable **nuevo** puede construirse por iteración; una vista o slice puede compartir memoria con la entrada. Declarar copia, propiedad y codificación / A **new** mutable buffer may be built iteratively; a view or slice may share input storage. Declare copying, ownership, and encoding |
| F5–F7, V2 | Reconstruir una secuencia o usar acumuladores sin mutar la entrada; una lista enlazada no ofrece acceso indexado constante por su nombre / Rebuild a sequence or use accumulators without mutating input; a linked list does not gain constant-time indexed access by its name |
| F8 | Clase transversal, no una segunda implementación obligatoria; conserva la variante asignada / Cross-cutting class, not a mandatory second implementation; retain the assigned variant |
| F9, V4 | Describir la relación entre entrada concreta, estado y salida calculada; documentar errores representables y coste del recorrido / Describe the relation between ground input, state, and computed output; document representable errors and traversal cost |

**ES:** En UTF-8 se decodifican secuencias completas; en UTF-16, los pares
sustitutos válidos producen un punto y los sustitutos aislados se rechazan.
Si el decodificador reemplaza datos inválidos por defecto, usa una modalidad
estricta o valida explícitamente. En memoria manual, preserva la longitud
para `U+0000`, comprueba el tamaño de salida y libera buffers parciales ante
fallos; no devuelvas éxito truncado.

**EN:** UTF-8 requires decoding complete sequences; in UTF-16, valid surrogate
pairs yield one point and isolated surrogates are rejected. If the decoder
replaces invalid data by default, use strict mode or validate explicitly.
With manual memory, retain length for `U+0000`, check output size, and free
partial buffers on failure; do not return truncated success.

## 3. Dos formas de recorrer / Two traversal forms

**ES:** El primer esquema no indexa el texto nativo: decodifica de izquierda a
derecha y escribe cada punto convertido. `finish` solo tiene éxito cuando toda
la entrada fue validada. `upper_ascii` es el helper definido por la
especificación, no una función de caja de biblioteca.

**EN:** The first sketch does not index the native string: it decodes from
left to right and writes each converted point. `finish` succeeds only after
the entire input has been validated. `upper_ascii` is the specification's
helper, not a library case-conversion function.

```pseudocode
to_uppercase_stream(text)
    if text is null: throw invalid_input
    reader = strict_code_point_reader(text)
    output = new encoded buffer
    while reader has next
        c = reader.next()               # throws if malformed
        append_encoded(output, upper_ascii(c))
    return finish(output)
```

**ES:** Para una lista inmutable de puntos ya validados, un acumulador por
cabeza evita añadir repetidamente al final. Al terminar, una inversión
implementada manualmente restituye el orden; no es la transformación
`reverse` de biblioteca. Una recursión que crece con `n` añade pila salvo que
el lenguaje garantice optimización aplicable.

**EN:** For an immutable list of already validated points, a front-built
accumulator avoids repeated append. At the end, a manually implemented
reversal restores order; it is not the library `reverse` transformation.
Recursion growing with `n` adds stack unless the language guarantees an
applicable optimization.

```pseudocode
filter_points(remaining, acc)
    if remaining is empty: return reverse_manually(acc)
    c = head(remaining)
    if is_blank(c): return filter_points(tail(remaining), acc)
    return filter_points(tail(remaining), prepend(c, acc))
```

**ES:** Estos esquemas no sustituyen la validación, codificación ni costes del
módulo completo. Una concatenación que copie el prefijo en cada paso puede
elevar el tiempo a `O(n²)`; contar las asignaciones y conversiones reales.

**EN:** These sketches do not replace the complete module's validation,
encoding, or costs. Concatenation copying the prefix at every step may raise
time to `O(n²)`; count actual allocations and conversions.

## 4. Validación / Validation

**ES:** Comprueba cada operación con ASCII, puntos no ASCII, `U+0000`,
vacío y errores representables; para padding usa anchuras menor, igual y
mayor que la longitud en puntos de código. Verifica la entrada intacta y que
un decodificador estricto rechace datos mal formados. Documenta costes,
codificación, propiedad y adaptación elegida en el README.

**EN:** Check each operation with ASCII, non-ASCII points, `U+0000`, empty
input, and representable errors; for padding use widths smaller than, equal
to, and larger than the code-point length. Verify unchanged input and strict
rejection of malformed data. Document costs, encoding, ownership, and the
chosen adaptation in the README.
