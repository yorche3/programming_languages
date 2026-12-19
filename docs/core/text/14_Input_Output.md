---
layout: default
title: 14 — Controlled File I/O
description: Entrada y salida reproducible con fixtures compartidos / Reproducible input and output with shared fixtures
nav_order: 4
parent: Procesamiento Contiguo / Contiguous Processing
grand_parent: Core
---

# 🚀 14 — Controlled File I/O

> [← Volver a 13_Substr](13_Substr.md)  
> [↑ Volver a inicio / Back to home](../../index.md)

## 🎯 Objetivo / Objective

| Español | English |
|---|---|
| Cruzar la frontera entre texto en memoria y archivos mediante lectura, escritura y anexado explícitos. Preservar el contenido UTF-8 y hacer observables los errores de codificación y de sistema de archivos. | Cross the boundary between in-memory text and files through explicit reading, writing, and appending. Preserve UTF-8 content and make encoding and filesystem errors observable. |

## 🧭 Cómo leer este módulo / How to read this module

**ES:** Parte de la representación de texto del
[`11_Transformations.md`](11_Transformations.md). Lee el flujo de bytes,
el contrato de cada modo y los fixtures antes de escribir pruebas. La
[guía](../../implementations/14_Input_Output.md) compara formas de gestionar
recursos y de validar UTF-8. El módulo está planificado; no se atribuyen
implementaciones ni resultados de pruebas a los lenguajes.

**EN:** Start with text representation in
[`11_Transformations.md`](11_Transformations.md). Read the byte flow, each
mode's contract, and the fixtures before writing tests. The
[guide](../../implementations/14_Input_Output.md) compares resource management
and UTF-8 validation. The module is planned; no implementations or test
results are attributed to languages.

## 🧠 Fundamento teórico y modelo conceptual / Theoretical foundation and conceptual model

### Texto, bytes y frontera / Text, bytes, and boundary

**ES:** Un archivo almacena bytes; una cadena representa texto. Leer requiere
abrir, obtener bytes y decodificar; escribir requiere codificar y entregar
bytes al sistema de archivos. La codificación UTF-8 permite que un punto de
código ocupe varios bytes: la longitud en bytes y la longitud en puntos de
código no son intercambiables.

**EN:** A file stores bytes; a string represents text. Reading requires
opening, obtaining bytes, and decoding; writing requires encoding and
delivering bytes to the filesystem. UTF-8 can use multiple bytes for a code
point: byte length and code-point length are not interchangeable.

```text
read_text:    archivo / file -> bytes -> UTF-8 estricto / strict -> texto / text
write_text:   texto / text -> UTF-8 estricto / strict -> bytes -> archivo / file
append_text:  archivo previo / prior file -> validar / validate
              texto nuevo / new text -> UTF-8 -> añadir bytes / append bytes
```

**ES:** La decodificación estricta rechaza secuencias inválidas o
incompletas; no las reemplaza por un carácter de sustitución. Los saltos
de línea son contenido: `\r\n` y `\n` se preservan tal como se reciben.
No se añade automáticamente un salto ni una marca de orden de bytes (BOM).
Si la entrada contiene `U+FEFF`, se conserva como contenido.

**EN:** Strict decoding rejects invalid or incomplete sequences; it does not
replace them with a replacement character. Line endings are content:
`\r\n` and `\n` are preserved as received. No newline or byte-order mark
(BOM) is added automatically. If input contains `U+FEFF`, preserve it as
content.

### Tres modos, tres efectos / Three modes, three effects

```text
inicial / initial:  "uno"
read_text:          devuelve / returns "uno"; archivo sin cambios / unchanged
write_text("dos"):  archivo / file = "dos"
append_text("!"):   archivo / file = "dos!"
```

**ES:** `write_text` crea o sustituye; `append_text` crea o añade. Antes
de anexar a un archivo existente se verifica **todo** su contenido como UTF-8
válido: si falla, no se abre para escritura ni se añaden bytes. Un archivo
ausente se crea vacío antes de incorporar el texto nuevo.

**EN:** `write_text` creates or replaces; `append_text` creates or adds.
Before appending to an existing file, verify **all** its contents as valid
UTF-8: if validation fails, do not open it for writing or append bytes. An
absent file is created empty before adding the new text.

### Recursos, errores y costes / Resources, errors, and costs

**ES:** Cada apertura debe tener un cierre, incluso si falla la lectura,
escritura o decodificación. El éxito se comunica solo después de comprobar
escrituras y cierre. No se convierte un error en texto vacío ni en éxito.
Si el sistema falla durante una escritura, puede haber contenido parcial:
este ejercicio no promete transacciones ni recuperación automática.

**EN:** Every open needs a close, including when reading, writing, or
decoding fails. Report success only after checking writes and close. Do not
turn an error into empty text or success. A filesystem failure during writing
may leave partial content: this exercise does not promise transactions or
automatic recovery.

**ES:** Sean `s` los bytes previos y `t` los bytes nuevos. En el modelo de
transferencia y codificación lineales, leer cuesta `O(s)`; escribir cuesta
`O(t)` más los costes del sistema de archivos; anexar cuesta `O(s + t)`
porque primero valida lo existente. Leer todo el archivo o codificar toda la
salida puede usar memoria proporcional; validar por bloques acotados también
es posible si se conserva el estado del decodificador entre bloques.

**EN:** Let `s` be prior bytes and `t` new bytes. In a linear transfer and
encoding model, reading costs `O(s)`; writing costs `O(t)` plus filesystem
costs; appending costs `O(s + t)` because it validates existing content
first. Reading the entire file or encoding the entire output can use
proportional memory; bounded-block validation is also possible if decoder
state is preserved between blocks.

## 📝 Especificación / Specification

### 📋 Enunciado y contrato / Problem statement and contract

**ES:** Implementar `read_text(path)`, `write_text(path, text)` y
`append_text(path, text)` con UTF-8 estricto. Pueden usarse las operaciones
estándar de archivos, codificación y decodificación del lenguaje: el
ejercicio estudia la frontera de I/O y sus errores, no reimplementa UTF-8.
No se requieren dependencias externas de producción.

**EN:** Implement `read_text(path)`, `write_text(path, text)`, and
`append_text(path, text)` using strict UTF-8. The language's standard file,
encoding, and decoding operations may be used: the exercise studies the I/O
boundary and its errors, not a reimplementation of UTF-8. External production
dependencies are not required.

| Operación / Operation | Comportamiento observable / Observable behavior |
|---|---|
| `read_text(path)` | Devuelve el contenido decodificado sin cambios; no modifica el archivo / Returns decoded content unchanged; does not modify the file |
| `write_text(path, text)` | Crea el archivo si falta; si existe, sustituye su contenido por la codificación exacta / Creates a missing file; replaces existing content with the exact encoding |
| `append_text(path, text)` | Crea el archivo si falta; si existe, valida todo su contenido y después añade la codificación exacta / Creates a missing file; if present, validates all content then appends the exact encoding |

**ES:** Las operaciones de escritura no requieren un valor de retorno
significativo; comunican el fallo mediante la excepción idiomática. Una
ruta nula o inválida, texto nulo cuando sea representable y texto no
codificable producen error. La cadena vacía es válida: `write_text` deja
un archivo vacío y `append_text` valida el anterior o crea uno vacío.
No se crean automáticamente directorios padres.

**EN:** Write operations require no meaningful return value; failure is
communicated by an idiomatic exception. A null or invalid path, null text
when representable, and unencodable text are errors. Empty text is valid:
`write_text` leaves an empty file and `append_text` validates the prior file
or creates an empty one. Parent directories are not created automatically.

### Codificación, recursos y errores / Encoding, resources, and errors

**ES:** Toda lectura o validación usa UTF-8 estricto, sin sustitución ni
normalización de saltos. La codificación de texto nuevo se valida antes de
abrir el archivo para modificarlo. `append_text` necesita permiso de lectura
del archivo existente para validar su contenido, además del permiso de
escritura; un error de permisos **no** se trata como archivo ausente.

**EN:** All reading or validation uses strict UTF-8, without replacement or
line-ending normalization. Validate encoding of new text before opening the
file for modification. `append_text` needs read permission on an existing
file to validate it, in addition to write permission; a permission error is
**not** treated as a missing file.

**ES:** Se propagan errores de apertura, lectura, decodificación, escritura
y cierre. Una escritura parcial no es éxito; el recurso se cierra aun cuando
ocurra un error. No se prometen atomicidad, rollback ni sincronización entre
procesos. El contrato de validación y anexado presupone que ningún otro
proceso modifica o sustituye el archivo durante la operación.

**EN:** Propagate open, read, decode, write, and close errors. A partial write
is not success; close the resource even when an error occurs. Atomicity,
rollback, and cross-process synchronization are not promised. The validation
and append contract assumes no other process modifies or replaces the file
during the operation.

### Fixtures canónicos / Canonical fixtures

**ES:** La referencia del monorepo vive en
[`fixtures/input_output/`](fixtures/input_output/). Cada submódulo conserva
copias versionadas, idénticas en bytes, bajo `test/fixtures/` o el directorio
de pruebas idiomático declarado en su README. El submódulo se prueba sin
depender de una ruta al monorepo. Los archivos de texto canónicos usan UTF-8
y LF, incluido un LF final; su
archivo `.gitattributes` fija LF en checkout.
Las copias de cada submódulo deben preservar esos bytes también.

**EN:** The monorepo reference lives under
[`fixtures/input_output/`](fixtures/input_output/). Each submodule keeps
byte-identical versioned copies under `test/fixtures/` or the idiomatic test
directory declared in its README. Test the submodule without depending on a
monorepo path. Canonical text files use UTF-8 and LF, including a final LF;
their `.gitattributes` fixes LF on
checkout. Each submodule's copies must preserve those bytes too.

| Fixture | Contenido o uso / Content or use |
|---|---|
| [`plain.txt`](fixtures/input_output/plain.txt) | Dos líneas ASCII con LF final / Two ASCII lines with final LF |
| [`unicode.txt`](fixtures/input_output/unicode.txt) | Texto Unicode UTF-8 con LF final / UTF-8 Unicode text with final LF |
| [`records.csv`](fixtures/input_output/records.csv) | Texto delimitado de ejemplo para lectura; aquí no se analiza CSV / Example delimited text for reading; CSV is not parsed here |
| [`invalid_utf8.hex`](fixtures/input_output/invalid_utf8.hex) | Bytes canónicos `c3 28`, escritos como hexadecimal para materializarlos en un archivo temporal / Canonical bytes `c3 28`, written as hexadecimal to materialize in a temporary file |

**ES:** El archivo hexadecimal es la **fuente versionada** del caso inválido;
la prueba convierte esos valores exactos a bytes en un archivo temporal, sin
crear una entrada base alternativa. Las pruebas escriben solo en directorios
temporales aislados y usan rutas resueltas desde los recursos de prueba,
no desde el directorio de trabajo actual.

**EN:** The hexadecimal file is the **versioned source** for the invalid
case; the test converts those exact values into bytes in a temporary file,
without creating an alternative base input. Tests write only in isolated
temporary directories and resolve paths from test resources, not the current
working directory.

### Variantes de implementación / Implementation variants

**ES:** La [guía](../../implementations/14_Input_Output.md) compara lectura
completa y por bloques, cierre de recursos y adaptaciones por lenguaje.
No relaja UTF-8 estricto ni exige implementar más de una variante.

**EN:** The [guide](../../implementations/14_Input_Output.md) compares
whole-file and block-based reading, resource closing, and language
adaptations. It does not relax strict UTF-8 or require multiple variants.

### Pseudocódigo / Pseudocode

**ES:** Los nombres `open`, `read`, `write_all` y `close` representan
operaciones estándar de I/O, no rutinas propias obligatorias. `write_all`
comprueba escrituras parciales; `finally` representa cierre seguro y
propagación de errores, traducidos a la forma idiomática.

**EN:** The names `open`, `read`, `write_all`, and `close` represent
standard I/O operations, not mandatory own routines. `write_all` checks
partial writes; `finally` represents safe closing and error propagation,
translated into idiomatic form.

```pseudocode
container input_output
    .- read_text(path)
        validate_path(path)
        file = open_read_binary(path)
        try
            bytes = read_all(file)
            return decode_utf8_strict(bytes)
        finally
            close(file)

    .- write_text(path, text)
        validate_path(path)
        if text is null: throw invalid_input
        bytes = encode_utf8_strict(text)     # valida antes de modificar
        file = open_write_create_truncate(path)
        try
            write_all(file, bytes)
        finally
            close(file)

    .- append_text(path, text)
        validate_path(path)
        if text is null: throw invalid_input
        bytes = encode_utf8_strict(text)     # valida antes de modificar
        try
            existing = open_read_binary(path)
        catch file_not_found
            existing = absent
        if existing is not absent
            try
                validate_utf8_strict(existing)
            finally
                close(existing)
        file = open_append_create(path)
        try
            write_all(file, bytes)
        finally
            close(file)
end container
```

**ES:** Solo `file_not_found` permite intentar crear el archivo; cualquier
otro fallo de apertura se propaga. Si falta un directorio padre, la creación
también falla. `validate_utf8_strict` consume hasta el final y comprueba
secuencias incompletas; no cambia el archivo. Si una operación y el cierre
fallan, la adaptación conserva información sobre ambos errores en lugar de
silenciarlos.

**EN:** Only `file_not_found` permits attempting file creation; every other
open failure propagates. If a parent directory is missing, creation also
fails. `validate_utf8_strict` consumes to the end and checks incomplete
sequences; it does not change the file. If an operation and closing both
fail, the adaptation retains information about both errors rather than silently
discarding them.

## 🧪 Casos de prueba / Test Cases

| Caso / Case | Entrada o estado / Input or state | Resultado / Result |
|---|---|---|
| Lectura ASCII / ASCII read | Copia de `plain.txt` / Copy of `plain.txt` | `"First line\nSecond line\n"` |
| Lectura Unicode / Unicode read | Copia de `unicode.txt` / Copy of `unicode.txt` | `"¡Hola, ñ! 😀\n"` |
| Texto delimitado / Delimited text | Copia de `records.csv` / Copy of `records.csv` | `"id,name\n1,Ana\n2,Zoé\n"` |
| Crear y releer / Create and reread | `write_text(path, "ñ")` en ruta ausente / on missing path | Bytes UTF-8 de `"ñ"`; `read_text` devuelve `"ñ"` / UTF-8 bytes of `"ñ"`; `read_text` returns `"ñ"` |
| Sobrescribir / Overwrite | Archivo con `"antiguo"`; `write_text(path, "nuevo")` | Solo `"nuevo"`, sin restos / Only `"nuevo"`, no remainder |
| Anexar / Append | Archivo con `"A"`; `append_text(path, "B")` | `"AB"`; sin salto agregado / no added newline |
| Anexar a ausente / Append to missing | `append_text(path, "B")` en ruta ausente / on missing path | Archivo creado con `"B"` / File created with `"B"` |
| Vacío / Empty | `write_text(path, "")`; `append_text(missing, "")` | Ambos archivos vacíos / Both files empty |
| Saltos exactos / Exact line endings | Escribir y leer / Write and read `"A\r\nB\n"` | Los mismos puntos y bytes UTF-8 / Same code points and UTF-8 bytes |
| BOM y cero / BOM and zero | Escribir y leer / Write and read `"\uFEFFa\u0000"` | Contenido idéntico, sin BOM adicional / Identical content, no extra BOM |
| UTF-8 inválido / Invalid UTF-8 | Bytes de `invalid_utf8.hex`; leer o anexar / Bytes from `invalid_utf8.hex`; read or append | Excepción; anexar no cambia bytes previos / Exception; append leaves prior bytes unchanged |
| UTF-8 incompleto / Incomplete UTF-8 | Archivo temporal con bytes `e2 82`; leer o anexar / Temporary file with bytes `e2 82`; read or append | Excepción; anexar no cambia bytes previos / Exception; append leaves prior bytes unchanged |
| Ruta ausente / Missing path | `read_text(missing)` | Excepción de archivo ausente / Missing-file exception |
| Directorio padre ausente / Missing parent | Escritura y anexado bajo padre ausente / Write and append below missing parent | Excepción; no se crea el padre / Exception; parent not created |
| Permisos / Permissions | Operación sin permiso, si el entorno permite reproducirlo / Operation without permission, if reproducible in the environment | Excepción; si no es reproducible, omisión explícita / Exception; explicit skip if not reproducible |
| Entrada inválida / Invalid input | Ruta o texto nulo si es representable; texto no codificable / Null path or text if representable; unencodable text | Excepción antes de modificar archivo / Exception before modifying file |

## ✅ Criterios de aceptación / Acceptance Criteria

- [ ] **ES:** Lectura, escritura y anexado cumplen sus efectos y usan UTF-8 estricto sin normalizar ni añadir contenido.
      **EN:** Read, write, and append have their stated effects and use strict UTF-8 without normalization or added content.
- [ ] **ES:** El anexado valida íntegramente el contenido previo y no lo modifica si es inválido.
      **EN:** Append validates prior content completely and does not modify it if invalid.
- [ ] **ES:** Los fixtures canónicos se copian y versionan en el submódulo; las pruebas son independientes del directorio de trabajo y usan salidas temporales aisladas.
      **EN:** Canonical fixtures are copied and versioned in the submodule; tests are working-directory independent and use isolated temporary outputs.
- [ ] **ES:** Errores de I/O y codificación se propagan, y los recursos se cierran también ante fallos.
      **EN:** I/O and encoding errors propagate, and resources are closed on failure too.
- [ ] **ES:** El README documenta codificación, recursos, errores, costes y adaptaciones idiomáticas.
      **EN:** The README documents encoding, resources, errors, costs, and idiomatic adaptations.

## 📂 Ubicación esperada / Expected Location

```text
{language}/core/text/input_output/
├── src/
├── test/
│   └── fixtures/
└── README.md
```

**ES:** El árbol es ilustrativo; código, pruebas y copias de fixtures se
separan según las convenciones del lenguaje.

**EN:** The tree is illustrative; source, tests, and fixture copies are
separated according to language conventions.

## 📚 Referencias / References

| Fuente / Source | Aporte / Contribution |
|---|---|
| Yergeau, [RFC 3629: UTF-8](https://www.rfc-editor.org/rfc/rfc3629.html), 2003 | Codificación UTF-8 y secuencias inválidas / UTF-8 encoding and invalid sequences |
| Unicode Consortium, [*The Unicode Standard*, capítulo / chapter 3](https://www.unicode.org/versions/Unicode16.0.0/core-spec/chapter-3/) | Valores escalares y conformidad de codificación / Scalar values and encoding conformance |
| [Guía de implementación / Implementation guide](../../implementations/14_Input_Output.md) | Recursos, variantes y validación / Resources, variants, and validation |

## ▶️ Siguiente / Next

👉 Sigue con [`15_Basic_ETL.md`](15_Basic_ETL.md).

👉 Continue with [`15_Basic_ETL.md`](15_Basic_ETL.md).
