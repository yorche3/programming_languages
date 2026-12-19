---
layout: default
title: 15 — Basic ETL
description: Pipeline ETL reproducible que reutiliza algoritmos propios / Reproducible ETL pipeline reusing own algorithms
nav_order: 5
parent: Procesamiento Contiguo / Contiguous Processing
grand_parent: Core
---

# 🚀 15 — Basic ETL

> [← Volver a 14_Input_Output](14_Input_Output.md)
>
> [↑ Volver a inicio / Back to home](../../index.md)

## 🎯 Objetivo / Objective

| Español | English |
|---|---|
| Integrar lectura, validación, normalización, búsqueda y ordenamiento propios en un flujo determinista. Conservar la relación entre cada ID y su fila, incluso cuando hay IDs repetidos, y hacer visibles los rechazos y costes. | Integrate own reading, validation, normalization, searching, and sorting into a deterministic flow. Preserve the association between each ID and its row, even with repeated IDs, and make rejections and costs visible. |

## 🧭 Cómo leer este módulo / How to read this module

**ES:** Parte de [`11_Transformations.md`](11_Transformations.md) y
[`14_Input_Output.md`](14_Input_Output.md), y de las funciones numéricas de
[`05_Naive_Sort.md`](../algorithms/05_Naive_Sort.md) y
[`10_Searching.md`](../algorithms/10_Searching.md). Lee el flujo, el
contrato y el fixture antes de las variantes de la
[guía](../../implementations/15_Basic_ETL.md). El módulo está planificado:
no se atribuyen implementaciones ni resultados de pruebas a los lenguajes.

**EN:** Start with [`11_Transformations.md`](11_Transformations.md) and
[`14_Input_Output.md`](14_Input_Output.md), and numeric functions from
[`05_Naive_Sort.md`](../algorithms/05_Naive_Sort.md) and
[`10_Searching.md`](../algorithms/10_Searching.md). Read the flow, contract,
and fixture before the variants in the
[guide](../../implementations/15_Basic_ETL.md). The module is planned:
no implementations or test results are attributed to languages.

## 🧠 Fundamento teórico y modelo conceptual / Theoretical foundation and conceptual model

### Extraer, transformar y cargar / Extract, transform, and load

**ES:** ETL separa la lectura de la fuente (**extract**), las decisiones
sobre sus datos (**transform**) y la escritura del resultado (**load**).
Aquí la fuente y el destino son archivos; no se necesita una base de datos.
Las filas incorrectas se informan por separado y las válidas que no pasan
el filtro no se consideran errores.

**EN:** ETL separates reading the source (**extract**), decisions about its
data (**transform**), and writing the result (**load**). Here source and
destination are files; no database is needed. Invalid rows are reported
separately, and valid rows that do not pass the filter are not errors.

```text
entrada UTF-8 / UTF-8 input
        |
        v
cabecera -> filas -> comprobar formato -> trim -> validar -> buscar ID
header      rows     check format                 validate    search ID
                          |                         |            |
                          +---- rechazos / rejects -+      filas retenidas
                                                           retained rows
                                                                 |
                                                       ordenar IDs / sort IDs
                                                                 |
                                                   reconstruir filas / rebuild rows
                                                                 |
                                                          salida UTF-8 / output
```

**ES:** La separación importa: se valida **antes** del filtro, para que una
fila inválida no desaparezca silenciosamente solo porque no coincida con un
ID permitido. La salida se escribe después de procesar todas las filas.

**EN:** Separation matters: validate **before** filtering, so an invalid row
does not silently disappear merely because it does not match an allowed ID.
Output is written after all rows have been processed.

### Ordenar números sin perder filas / Sort numbers without losing rows

**ES:** Los algoritmos previos ordenan **enteros**, no registros. Para
permitidos `[-1, 2]`, los IDs retenidos en el fixture son `[2, -1, 2]`:

```text
filas / rows:       (2, Ana)  (-1, Zoé)  (2, Beto)
IDs ordenados:      -1         2           2
filas reconstruidas:
                    (-1, Zoé) (2, Ana)    (2, Beto)
```

**ES:** La referencia toma cada ID ordenado y selecciona la **primera fila
no utilizada** con ese ID. Así conserva el orden de entrada de los
duplicados, aun si el ordenamiento de enteros no es estable. Una bandera
por fila evita usar la misma dos veces.

**EN:** The reference takes each sorted ID and selects the **first unused
row** with that ID. This preserves duplicate input order even if the integer
sort is not stable. One flag per row prevents using the same row twice.

### Costes e invariantes / Costs and invariants

**ES:** Tras procesar cada línea, toda línea anterior es válida, filtrada o
registrada una vez como rechazo. Al reconstruir, cada ID ya procesado tiene
una fila distinta en la salida y los duplicados conservan su orden.
Cada recorrido avanza sobre una entrada finita.

**EN:** After each line, every earlier line is valid, filtered out, or
recorded once as rejected. During reconstruction, each processed ID has a
distinct output row and duplicates retain order. Each traversal advances
over finite input.

**ES:** Sean `B` los bytes de entrada y salida, `N` las filas de datos,
`A` los IDs permitidos y `R` las filas retenidas. Con recorridos lineales,
acceso indexado constante, búsqueda lineal por fila, selection sort y
reconstrucción por búsqueda de fila, la referencia cuesta
`O(B + A + N*A + R²)` tiempo y `O(B + A + N + R)` espacio como cota
de trabajo de esta composición. Las copias, codificación, almacenamiento
de rechazos y operaciones del sistema de archivos se cuentan; una variante
con otra estructura o algoritmo debe justificar su propio coste.

**EN:** Let `B` be input and output bytes, `N` data rows, `A` allowed IDs,
and `R` retained rows. With linear traversals, constant-time indexed access,
linear search per row, selection sort, and row-by-row reconstruction, the
reference takes `O(B + A + N*A + R²)` time and `O(B + A + N + R)` space as
an upper bound for this composition. Count copies, encoding, rejection
storage, and filesystem operations; a variant using another structure or
algorithm must justify its own cost.

## 📝 Especificación / Specification

### 📋 Enunciado y contrato / Problem statement and contract

**ES:** Crear la operación conceptual `process(input_path, output_path,
allowed_ids)`. Lee la entrada con el módulo 14, procesa las filas, escribe
la salida con `write_text` y devuelve los rechazos en orden de línea. Los
nombres y la representación de la lista de rechazos se adaptan al lenguaje.

**EN:** Create the conceptual operation `process(input_path, output_path,
allowed_ids)`. Read input with module 14, process rows, write output with
`write_text`, and return rejections in line order. Names and the rejection
list representation adapt to the language.

| Elemento / Element | Contrato / Contract |
|---|---|
| Entrada / Input | UTF-8 estricto; cabecera exacta `id,name`; dos campos separados por coma, sin comillas / Strict UTF-8; exact `id,name` header; two comma-separated fields, no quotes |
| ID | Decimal con signo, rango de 32 bits `[-2147483648, 2147483647]` / Signed decimal, 32-bit range `[-2147483648, 2147483647]` |
| Nombre / Name | Texto Unicode no vacío después de `trim` del módulo 11 / Nonempty Unicode text after module 11 `trim` |
| Filtro / Filter | Conservar todas las filas válidas cuyo ID está en `allowed_ids` / Retain every valid row whose ID is in `allowed_ids` |
| Orden / Order | ID numérico ascendente; conservar orden de entrada para IDs iguales / Ascending numeric ID; retain input order for equal IDs |
| Salida / Output | UTF-8; cabecera `id,name`, filas normalizadas y LF final en cada línea / UTF-8; `id,name` header, normalized rows, and final LF on every line |
| Rechazos / Rejections | Lista de pares `(línea, motivo)` para filas inválidas, en orden de entrada / List of `(line, reason)` pairs for invalid rows, in input order |

### Formato y validación / Format and validation

**ES:** La primera línea debe ser exactamente `id,name`; si falta o difiere,
se produce una excepción antes de escribir la salida. Se aceptan finales
de línea LF y CRLF, mezclados si hace falta, y la última línea puede no tener
salto. El LF final no crea una fila vacía adicional; una línea de datos
vacía real sí se valida y rechaza. Un BOM inicial es contenido y hace que la
cabecera no coincida.

**EN:** The first line must be exactly `id,name`; if missing or different,
raise an exception before writing output. LF and CRLF line endings are
accepted, mixed if necessary, and the final line may have no ending. A final
LF does not create an extra empty row; an actual empty data line is validated
and rejected. An initial BOM is content and makes the header fail to match.

**ES:** Los campos se separan **manualmente** por coma. No se admiten
comillas, campos escapados ni saltos de línea dentro de campos: no es un
parser CSV completo. Se aplica `trim` del módulo 11 a ambos campos. El ID
admite un signo `+` o `-` opcional y uno o más dígitos ASCII; se permiten
ceros iniciales. La salida escribe el valor decimal canónico, sin `+` ni
ceros iniciales (`-0` se escribe `0`). El nombre conserva su contenido
interior y sus puntos Unicode; solo se recortan los blancos de los extremos
definidos por `trim`.

**EN:** Fields are separated **manually** on commas. Quotes, escaped fields,
and line breaks inside fields are not supported: this is not a full CSV
parser. Apply module 11 `trim` to both fields. The ID accepts an optional
`+` or `-` sign and one or more ASCII digits; leading zeros are allowed.
Output writes the canonical decimal value, without `+` or leading zeros
(`-0` is written as `0`). The name retains inner content and Unicode
points; only edge whitespace defined by `trim` is removed.

**ES:** Cada fila inválida produce **un** rechazo con número de línea física
base uno, contando la cabecera como línea 1. Si concurren errores, se usa
el primer motivo de esta lista:

**EN:** Each invalid row produces **one** rejection with a one-based physical
line number, counting the header as line 1. If errors overlap, use the first
reason from this list:

| Orden / Order | Motivo / Reason | Condición / Condition |
|---|---|---|
| 1 | `unsupported_quote` | La línea contiene `"` / The line contains `"` |
| 2 | `invalid_line_break` | Hay un `\r` que no forma el final CRLF de la línea / A `\r` is not part of the line's CRLF ending |
| 3 | `invalid_columns` | La línea no contiene exactamente una coma / The line does not contain exactly one comma |
| 4 | `invalid_id` | ID vacío, sintaxis inválida o fuera del rango de 32 bits / Empty ID, invalid syntax, or outside the 32-bit range |
| 5 | `invalid_name` | Nombre vacío después de `trim` / Name empty after `trim` |

**ES:** `allowed_ids` es una secuencia válida de enteros de 32 bits; vacía
es válida y no retiene filas. Se validan sus elementos antes de procesar la
entrada. Una fila válida no seleccionada no genera rechazo. Los datos
inválidos de una fila se reportan y el proceso continúa; una ruta inválida,
un filtro inválido, una cabecera inválida o un error de I/O produce una
excepción idiomática. Las operaciones de carga y sus límites de atomicidad
son los del módulo 14.

**EN:** `allowed_ids` is a valid sequence of 32-bit integers; empty is valid
and retains no rows. Validate its elements before processing input. A valid
unselected row is not a rejection. Invalid row data is reported and the
process continues; invalid paths, filter, header, or I/O errors produce an
idiomatic exception. Load operations and their atomicity limits follow
module 14.

### Dependencias y orden / Dependencies and order

**ES:** La referencia reutiliza `input_output.read_text` y `write_text`,
`transformations.trim`, `searching.linear_search` para el filtro y
`naive_sort.selection_sort` para los IDs. No se usan un parser CSV completo,
JSON, regex, búsqueda ni ordenamiento de biblioteca. Puede elegirse otro
ordenamiento propio previo que admita todo el dominio acordado; se cuentan
sus costes y se conserva la asociación y estabilidad de las filas.

**EN:** The reference reuses `input_output.read_text` and `write_text`,
`transformations.trim`, `searching.linear_search` for filtering, and
`naive_sort.selection_sort` for IDs. Do not use a full CSV parser, JSON,
regex, or library search or sorting. Another previous own sorting algorithm
may be chosen if it supports the full agreed domain; count its costs and
preserve row association and stability.

**ES:** Los módulos previos deben importarse, no copiarse. Si una dependencia
no existe en el lenguaje, se documenta el bloqueo en lugar de sustituirla
silenciosamente. En el roadmap actual `searching` está planificado; este
documento no afirma que ya exista.

**EN:** Previous modules must be imported, not copied. If a dependency does
not exist in the language, document the blocker rather than silently
substituting it. In the current roadmap `searching` is planned; this document
does not claim it already exists.

**ES:** La referencia lee toda la entrada antes de cargar la salida. Si
ambas rutas designan el mismo archivo, la carga lo sobrescribe: para conservar
la fuente deben usarse destinos distintos. No se promete copia de seguridad
ni rollback ante un fallo durante la escritura.

**EN:** The reference reads all input before loading output. If both paths
identify the same file, loading overwrites it: use different destinations to
preserve the source. No backup or rollback is promised on a write failure.

### Fixtures canónicos / Canonical fixtures

**ES:** Los archivos [`input.csv`](fixtures/basic_etl/input.csv) y
[`expected_output.csv`](fixtures/basic_etl/expected_output.csv) son la
referencia versionada del monorepo. Cada submódulo conserva copias idénticas
en bytes en su directorio de pruebas, independientes de la ruta del
monorepo. Están en UTF-8 con LF y LF final; el `.gitattributes` del directorio
fija LF al hacer checkout. Las copias también deben preservar esos bytes.
Para el caso de referencia, `allowed_ids = [-1, 2]`.

**EN:** [`input.csv`](fixtures/basic_etl/input.csv) and
[`expected_output.csv`](fixtures/basic_etl/expected_output.csv) are the
monorepo's versioned reference. Each submodule keeps byte-identical copies
in its test directory, independent of the monorepo path. They use UTF-8
with LF and a final LF; the directory's `.gitattributes` fixes LF at
checkout. Copies must preserve those bytes too. For the reference case,
`allowed_ids = [-1, 2]`.

**ES:** Los rechazos esperados son `[(5, invalid_id), (6, invalid_name),
(8, invalid_id), (9, invalid_columns), (10, unsupported_quote)]`.
La línea 7 es válida pero queda fuera del filtro.

**EN:** Expected rejections are `[(5, invalid_id), (6, invalid_name),
(8, invalid_id), (9, invalid_columns), (10, unsupported_quote)]`.
Line 7 is valid but excluded by the filter.

### Variantes de implementación / Implementation variants

**ES:** La [guía](../../implementations/15_Basic_ETL.md) compara formas
de representar filas y recuperar su asociación con IDs ordenados. Las
alternativas no sustituyen dependencias ni relajan la estabilidad.

**EN:** The [guide](../../implementations/15_Basic_ETL.md) compares ways to
represent rows and recover their association with sorted IDs. Alternatives
do not replace dependencies or relax stability.

### Pseudocódigo / Pseudocode

**ES:** `physical_lines` recorre manualmente el texto, reconoce LF y CRLF
según el contrato y devuelve líneas numeradas; no genera una línea ficticia
tras el LF final. `parse_record` comprueba motivos en el orden indicado,
separa la única coma manualmente y usa `trim`. `parse_i32` valida sintaxis y
rango antes de convertir. Estos helpers no son un parser CSV de biblioteca.

**EN:** `physical_lines` manually traverses the text, recognizes LF and
CRLF per the contract, and returns numbered lines; it does not generate a
phantom line after final LF. `parse_record` checks reasons in the stated
order, separates the sole comma manually, and uses `trim`. `parse_i32`
validates syntax and range before conversion. These helpers are not a
library CSV parser.

```pseudocode
container basic_etl
    .- process(input_path, output_path, allowed_ids)
        validate_paths_and_i32_ids(input_path, output_path, allowed_ids)
        text = input_output.read_text(input_path)
        lines = physical_lines(text)
        if lines is empty or lines[0].content != "id,name"
            throw invalid_header
        retained = empty sequence
        rejections = empty sequence
        for line in lines after the header
            valid, id, name, reason = parse_record(line.content)
            if not valid
                append (line.number, reason) to rejections
            else if searching.linear_search(allowed_ids, id) != not_found
                append (id, name) to retained
        ids = sequence of the IDs in retained
        sorted_ids = naive_sort.selection_sort(ids)
        if sorted_ids is failure: throw dependency_error
        used = sequence(size(retained), false)
        output = "id,name\n"
        for id in sorted_ids
            i = 0
            while i < size(retained) and (used[i] or retained[i].id != id)
                i = i + 1
            if i == size(retained): throw internal_error
            used[i] = true
            append decimal_canonical(id), ",", retained[i].name, "\n" to output
        input_output.write_text(output_path, output)
        return rejections
end container
```

**ES:** Una búsqueda que no encuentra el ID significa «fila filtrada»,
no fallo. La secuencia `ids` es propia: si el sort la muta, no modifica los
registros ni `allowed_ids`. Un fallo inesperado de una dependencia no se
convierte en salida vacía. La construcción de salida usa un buffer
amortizado lineal o declara el coste real de concatenación.

**EN:** A search that does not find the ID means “filtered row,” not failure.
The `ids` sequence is owned: if sort mutates it, records and `allowed_ids`
remain unchanged. An unexpected dependency failure is not converted into
empty output. Output construction uses an amortized-linear buffer or
declares actual concatenation costs.

## 🧪 Casos de prueba / Test Cases

| Caso / Case | Entrada o estado / Input or state | Resultado / Result |
|---|---|---|
| Fixture completo / Complete fixture | `input.csv`, permitidos / allowed `[-1, 2]` | Bytes de `expected_output.csv`; rechazos líneas / rejections lines `5, 6, 8, 9, 10` |
| Duplicados estables / Stable duplicates | `(2, Ana)`, `(2, Beto)` | Ambos permanecen en ese orden / Both remain in that order |
| Sin coincidencias / No matches | Fixture; permitidos / allowed `[]` | Solo `id,name\n`; mismos rechazos / Header only; same rejections |
| ID canónico / Canonical ID | `+0002, Ana` y / and `-0, Beto` | `2,Ana` y / and `0,Beto`, si están permitidos / if allowed |
| Extremos / Boundaries | IDs `-2147483648`, `2147483647` y valores fuera de rango / IDs and out-of-range values | Extremos aceptados; fuera de rango `invalid_id` / Boundaries accepted; outside range `invalid_id` |
| Líneas / Line endings | Entrada equivalente con LF o CRLF y sin LF final / Equivalent input with LF or CRLF and no final LF | Misma salida canónica LF y números de línea / Same canonical LF output and line numbers |
| Línea vacía / Empty line | Línea de datos vacía entre otras / Empty data line between others | Un rechazo `invalid_columns`; sin línea ficticia por LF final / One `invalid_columns` rejection; no phantom line from final LF |
| Prioridad / Precedence | Fila con comillas y columnas inválidas / Row with quotes and invalid columns | Un solo rechazo `unsupported_quote` / One `unsupported_quote` rejection |
| Cabecera inválida / Invalid header | Archivo vacío, cabecera distinta o BOM inicial / Empty file, different header, or initial BOM | Excepción antes de escribir salida / Exception before writing output |
| Filtro inválido / Invalid filter | `allowed_ids` ausente o con entero fuera de 32 bits / Absent `allowed_ids` or integer outside 32 bits | Excepción antes de escribir salida / Exception before writing output |
| I/O inválido / Invalid I/O | Entrada inexistente o UTF-8 inválido / Missing input or invalid UTF-8 | Excepción del módulo 14 / Module 14 exception |
| Dependencia ausente / Missing dependency | El lenguaje no tiene una dependencia previa / Language lacks a previous dependency | Bloqueo documentado, sin sustitución silenciosa / Documented blocker, no silent substitution |

## ✅ Criterios de aceptación / Acceptance Criteria

- [ ] **ES:** Se reutilizan por importación los módulos propios de I/O, `trim`, búsqueda numérica y ordenamiento; no se usan equivalentes de biblioteca.
      **EN:** Own I/O, `trim`, numeric search, and sort modules are reused by import; library equivalents are not used.
- [ ] **ES:** Se valida cada fila antes de filtrar; la salida ordenada conserva todos los registros seleccionados y el orden de duplicados.
      **EN:** Each row is validated before filtering; sorted output preserves all selected records and duplicate order.
- [ ] **ES:** Los rechazos indican línea y motivo, y el fixture canónico produce la salida y rechazos indicados.
      **EN:** Rejections identify line and reason, and the canonical fixture produces the stated output and rejections.
- [ ] **ES:** Las pruebas usan copias versionadas de fixtures y salidas temporales aisladas; los errores de I/O no se silencian.
      **EN:** Tests use versioned fixture copies and isolated temporary output; I/O errors are not silenced.
- [ ] **ES:** El README documenta dependencias, representación, costes y adaptaciones; una dependencia ausente se declara como bloqueo.
      **EN:** The README documents dependencies, representation, costs, and adaptations; a missing dependency is declared as a blocker.

## 📂 Ubicación esperada / Expected Location

```text
{language}/core/text/basic_etl/
├── src/
├── test/
│   └── fixtures/
└── README.md
```

**ES:** El árbol es ilustrativo; código, pruebas y fixtures se separan según
las convenciones del lenguaje.

**EN:** The tree is illustrative; source, tests, and fixtures are separated
according to language conventions.

## 📚 Referencias / References

| Fuente / Source | Aporte / Contribution |
|---|---|
| IBM, [*What is ETL?*](https://www.ibm.com/think/topics/etl) | Etapas de extracción, transformación y carga / Extract, transform, and load stages |
| Shafranovich, [RFC 4180: CSV](https://www.rfc-editor.org/rfc/rfc4180.html) | Contraste con CSV completo: este ejercicio excluye comillas y escapes / Contrast with full CSV: this exercise excludes quotes and escapes |
| [Transformations](11_Transformations.md), [I/O](14_Input_Output.md), [Searching](../algorithms/10_Searching.md), [Naive Sort](../algorithms/05_Naive_Sort.md) | Contratos de las dependencias propias / Contracts of own dependencies |
| [Guía de implementación / Implementation guide](../../implementations/15_Basic_ETL.md) | Variantes, asociación de filas y costes / Variants, row association, and costs |

## ▶️ Siguiente / Next

👉 Continúa con [`16_Graph_Algorithms.md`](../structures/16_Graph_Algorithms.md).

👉 Continue with [`16_Graph_Algorithms.md`](../structures/16_Graph_Algorithms.md).
