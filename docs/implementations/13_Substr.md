---
layout: default
title: Guía 13 — Substring Search
nav_exclude: true
---

# 13 — Substr: referencias y variantes / References and variants

**ES:** Esta guía complementa la [especificación](../core/text/13_Substr.md).
Compara referencias y adaptaciones sin añadir requisitos ni atribuir
implementaciones a lenguajes. Boyer–Moore sigue siendo opcional.

**EN:** This guide complements the [specification](../core/text/13_Substr.md).
It compares references and adaptations without adding requirements or
attributing implementations to languages. Boyer–Moore remains optional.

## 1. Referencia y alternativas / Reference and alternatives

| Operación / Operation | Referencia / Baseline | Alternativas / Alternatives |
|---|---|---|
| LPS y KMP | Prefijos propios, retroceso con LPS e índice del texto que no retrocede / Proper prefixes, LPS fallback, and a text index that never moves backward | Otra convención de tabla o funciones recursivas, con traducción de índices documentada / Another table convention or recursive functions, with documented index translation |
| Tabla Z / Z table | Ventana semiabierta y reutilización del prefijo / Half-open window and prefix reuse | Ventana inclusiva o `z[0] = 0`, con límites y convención declarados / Inclusive window or `z[0] = 0`, with bounds and convention declared |
| Búsqueda Z / Z search | Patrón, separador etiquetado y texto en vista o secuencia / Pattern, tagged separator, and text in a view or sequence | Variante que compara patrón y texto sin separador; una unidad nativa fija sin respaldo no cubre todo el dominio / Variant comparing pattern and text without separator; a fixed native unit without fallback does not cover the full domain |
| Boyer–Moore | Extensión opcional, reglas declaradas / Optional extension, declared rules | Carácter malo solamente o más reglas; no afirmar costes de una variante para otra / Bad character only or additional rules; do not attribute one variant's bounds to another |

**ES:** KMP y Z son algoritmos distintos, no dos nombres para la misma
tabla. La comparación ingenua de cada prefijo desde cero puede ayudar a
verificar una tabla, pero tiene coste cuadrático y **no** cumple por sí sola
la referencia lineal. La primera coincidencia, la unidad y el indicador
siguen siendo los del oráculo del módulo 12.

**EN:** KMP and Z are different algorithms, not two names for the same table.
Naïvely comparing each prefix from scratch can help verify a table, but has
quadratic cost and does **not** by itself meet the linear reference. First
match, unit, and indicator remain those of the module 12 oracle.

## 2. Familias y representación / Families and representation

**ES:** Las [familias prácticas](../ruleset/PARADIGM_FAMILIES.md) orientan
la adaptación; no garantizan acceso o actualización constante. El tipo y la
codificación se comprueban en cada lenguaje.

**EN:** The [practical families](../ruleset/PARADIGM_FAMILIES.md) guide
adaptation; they do not guarantee constant-time access or updates. Check type
and encoding for each language.

| Grupo / Group | Opciones y límites / Options and limits |
|---|---|
| F1–F4, V1 | Tablas de enteros con actualización local y vista de solo lectura; comprobar propiedad y límites / Integer tables with local updates and a read-only view; check ownership and bounds |
| F5–F7, V2 | Estado reconstruido o representación con acceso y actualización adecuados; contar copias y pila / Rebuilt state or storage with suitable access and update; count copies and stack |
| F8 | Clase transversal que conserva V1; no exige implementar dos paradigmas / Cross-cutting class retaining V1; does not require two paradigms |
| F9, V4 | Relaciones sobre entrada concreta, tablas y resultado; no confundir ausencia con argumento inválido / Relations over ground input, tables, and result; do not confuse absence with invalid input |

**ES:** Una lista enlazada recorrida desde la cabeza para cada índice o una
colección persistente con actualizaciones no constantes puede exceder las
cotas lineales. Si el lenguaje necesita convertir a un vector, esa conversión
se cuenta; la salida de índice sigue usando la unidad declarada, que debe
coincidir con el oráculo. La recursión consume pila salvo optimización
garantizada. En memoria manual se comprueban tamaños y se liberan
asignaciones ante fallos.

**EN:** A linked list traversed from its head for every index or a persistent
collection with nonconstant updates can exceed linear bounds. If the
language must convert to a vector, count that conversion; the returned index
still uses the declared unit, which must match the oracle. Recursion consumes
stack unless optimization is guaranteed. With manual memory, check sizes and
release allocations on failure.

## 3. Separador sin colisión / Collision-free separator

**ES:** Una vista puede identificar su posición especial sin escoger un byte,
un carácter ni un punto de código reservado. Las posiciones ordinarias usan
la misma etiqueta y se comparan por valor; el separador tiene otra etiqueta.
Las dos ramas ordinarias deben usar la **misma** etiqueta, o un patrón nunca
podría coincidir con el texto.

**EN:** A view can identify its special position without choosing a reserved
byte, character, or code point. Ordinary positions use the same tag and
compare by value; the separator uses a different tag. Both ordinary branches
must use the **same** tag, or a pattern could never match text.

```pseudocode
virtual_size(pattern, text)
    return size(pattern) + 1 + size(text)

virtual_get(pattern, text, i)
    m = size(pattern)
    if i < m: return Value(pattern[i])
    if i == m: return Separator
    return Value(text[i - (m + 1)])
```

**ES:** `Value(x) == Value(y)` cuando `x == y`, `Separator == Separator`
y `Separator != Value(x)` para cualquier `x`. La etiqueta es conceptual:
un tipo suma, un registro o una comparación dependiente de la posición son
formas posibles. Comprueba desbordamiento de `m + 1 + n` y cuenta la vista
o secuencia que realmente se construya.

**EN:** `Value(x) == Value(y)` when `x == y`, `Separator == Separator`,
and `Separator != Value(x)` for every `x`. The tag is conceptual: a sum
type, record, or position-dependent comparison are possible forms. Check
overflow of `m + 1 + n` and count the view or sequence actually constructed.

**ES:** Se puede elegir un carácter nativo ausente **solo** si se verifica
que no aparece en ninguna entrada y existe un camino correcto para el caso
en que no quede ninguno libre. Un único `#` o un byte centinela sin esa
garantía no satisface el contrato.

**EN:** A native character may be chosen **only** if it is checked absent
from both inputs and there is a correct path when none is free. A fixed `#`
or sentinel byte without that guarantee does not satisfy the contract.

## 4. Retroceso de KMP / KMP fallback

**ES:** La referencia mantiene `matched` mediante un bucle. Una expresión
recursiva puede localizar el siguiente prefijo que podría aceptar la unidad
actual. Se invoca con `0 <= matched < size(pattern)` y una tabla LPS ya
construida; no consume la unidad del texto ni devuelve una coincidencia por
sí sola.

**EN:** The reference maintains `matched` using a loop. A recursive
expression can locate the next prefix that could accept the current unit.
Call it with `0 <= matched < size(pattern)` and an already built LPS table;
it does not consume the text unit or return a match by itself.

```pseudocode
fallback(pattern, lps, matched, unit)
    if matched > 0 and pattern[matched] != unit
        return fallback(pattern, lps, lps[matched - 1], unit)
    return matched
```

**ES:** Cada retroceso reduce `matched`, por lo que termina. El llamador
compara la unidad con `pattern[matched]`, avanza cuando corresponde y
retorna al completar el patrón. La suma de retrocesos es lineal en la
referencia; una pila recursiva se cuenta si no hay optimización garantizada.

**EN:** Every fallback decreases `matched`, so it terminates. The caller
compares the unit with `pattern[matched]`, advances when appropriate, and
returns when the pattern is complete. Total fallback is linear in the
reference; count recursive stack unless optimization is guaranteed.

## 5. Z: límites y primera posición / Z: bounds and first position

**ES:** La referencia usa `[left, right)` y `z[0] = n`; otra implementación
puede emplear una ventana inclusiva o devolver `z[0] = 0`. Estas elecciones
exigen ajustar las fórmulas, no cambiar las longitudes de `z[i]` para
`i > 0`. Para entrada vacía, la tabla está vacía en ambas convenciones.

**EN:** The reference uses `[left, right)` and `z[0] = n`; another
implementation may use an inclusive window or return `z[0] = 0`. Those
choices require adjusting formulas, not changing `z[i]` lengths for `i > 0`.
For empty input the table is empty in either convention.

**ES:** En la vista combinada, el texto empieza en `m + 1`. Un valor
`z[i] >= m` en esa zona corresponde a la posición `i - (m + 1)`. Revisar
los índices en orden creciente garantiza la primera coincidencia, incluso
cuando hay solapamientos. No se convierte el separador en un valor de
entrada ni se usa `z[0]` como índice de coincidencia.

**EN:** In the combined view, text starts at `m + 1`. A value `z[i] >= m`
in that region corresponds to position `i - (m + 1)`. Checking indices in
increasing order guarantees the first match, even with overlaps. Do not turn
the separator into an input value or use `z[0]` as a match index.

## 6. Validación / Validation

**ES:** Comprueba las tablas por separado con prefijos, repeticiones y
vacío; compara KMP y Z con el oráculo para presencia, ausencia, solapamiento
y patrón vacío. Incluye `U+0000`, caracteres que suelen usarse como
separador, índice según la unidad y un alfabeto finito completo cuando sea
representable. La extensión opcional se compara con el mismo oráculo y
declara sus reglas y costes.

**EN:** Check tables separately for prefixes, repeats, and empty input;
compare KMP and Z with the oracle for present, absent, overlapping, and
empty patterns. Include `U+0000`, characters often used as separators,
unit-dependent indices, and a complete finite alphabet when representable.
Compare the optional extension against the same oracle and declare its
rules and costs.
