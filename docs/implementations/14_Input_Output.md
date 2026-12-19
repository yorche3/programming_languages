---
layout: default
title: Guía 14 — Controlled File I/O
nav_exclude: true
---

# 14 — I/O: recursos y variantes / Resources and variants

**ES:** Esta guía complementa la [especificación](../core/text/14_Input_Output.md).
Compara formas de leer, validar y cerrar recursos sin cambiar el contrato ni
afirmar implementaciones homologadas.

**EN:** This guide complements the [specification](../core/text/14_Input_Output.md).
It compares ways to read, validate, and close resources without changing the
contract or claiming standardized implementations.

## 1. Referencia y alternativas / Reference and alternatives

| Aspecto / Aspect | Referencia / Baseline | Alternativa / Alternative |
|---|---|---|
| Lectura / Read | Leer bytes completos y decodificar estrictamente / Read all bytes and decode strictly | Decodificador incremental con estado entre bloques / Incremental decoder with state across blocks |
| Escritura / Write | Codificar y validar antes de abrir en modo truncado / Encode and validate before opening in truncate mode | Validar primero y codificar en otra pasada, o preparar bytes temporales antes de modificar / Validate first and encode in another pass, or prepare temporary bytes before modifying |
| Anexado / Append | Validar todo el archivo previo; abrir para anexar después / Validate all prior file contents; open for append afterwards | Validación incremental acotada; anexado directo sin validar **no** cumple / Bounded incremental validation; direct append without validation does **not** comply |
| Cierre / Close | Cierre garantizado tras cada apertura / Guaranteed close after every open | Bloque de recursos, gestión explícita o mecanismo idiomático equivalente / Resource block, explicit management, or equivalent idiomatic mechanism |

**ES:** Se permite usar I/O y codificadores de la biblioteca estándar. No
se permite un decodificador que sustituya secuencias inválidas, un modo de
texto que convierta saltos de línea ni añadir BOM o salto por defecto.
`U+FEFF` introducido por el llamador sí es contenido.

**EN:** Standard-library I/O and encoders are allowed. A decoder replacing
invalid sequences, a text mode converting line endings, or adding a BOM or
newline by default is not allowed. `U+FEFF` supplied by the caller is content.

## 2. Familias y recursos / Families and resources

**ES:** Las [familias prácticas](../ruleset/PARADIGM_FAMILIES.md) orientan
la adaptación; el mecanismo de errores, codificación y vida del descriptor se
verifica para cada lenguaje y biblioteca estándar.

**EN:** The [practical families](../ruleset/PARADIGM_FAMILIES.md) guide
adaptation; verify the error, encoding, and descriptor-lifetime mechanisms
for each language and standard library.

| Grupo / Group | Opciones y límites / Options and limits |
|---|---|
| F1–F4, V1 | Bloque de recurso, cierre explícito o mecanismo de alcance; comprobar lecturas y escrituras parciales / Resource block, explicit close, or scope mechanism; check partial reads and writes |
| F5–F7, V2 | Funciones de I/O y decodificador con estado explícito o mecanismo idiomático; no ocultar errores / I/O functions and decoder with explicit state or idiomatic mechanism; do not hide errors |
| F8 | Clase transversal que conserva V1; no requiere dos paradigmas / Cross-cutting class retaining V1; does not require two paradigms |
| F9, V4 | Relaciones con rutas concretas y errores observables; gestionar apertura y cierre de forma segura / Relations with ground paths and observable errors; manage open and close safely |

**ES:** Las excepciones concretas y la forma de representar fallos se adaptan
al lenguaje sin convertir un fallo en contenido vacío. Si un tipo no puede
representar `null`, documenta ese caso como no representable. Las pruebas de
permisos deben detectar si el entorno puede reproducir la denegación, por
ejemplo cuando se ejecutan con privilegios elevados.

**EN:** Adapt concrete exceptions and failure representation to the
language without turning failure into empty content. If a type cannot
represent `null`, document that case as unrepresentable. Permission tests
must detect whether the environment can reproduce denial, for example when
running with elevated privileges.

## 3. Validar por bloques / Validate in blocks

**ES:** Un carácter UTF-8 puede quedar partido entre dos lecturas. Una
validación incremental mantiene el decodificador entre bloques y comprueba
el estado final al llegar a EOF; validar cada bloque por separado rechazaría
algunas entradas válidas o pasaría por alto una secuencia incompleta.

**EN:** A UTF-8 character may be split across two reads. Incremental
validation keeps decoder state between blocks and checks final state at EOF;
validating each block separately would reject some valid inputs or miss an
incomplete sequence.

```pseudocode
validate_utf8_strict(file)
    decoder = new_strict_utf8_decoder()
    while file has more bytes
        chunk = read_next_block(file)
        decoder.feed(chunk)       # propaga errores / propagates errors
    decoder.finish()              # comprueba secuencia final / checks final sequence
```

**ES:** Esta rutina valida, pero no abre el archivo para anexar ni convierte
un error de permisos en ausencia. Para `append_text`, se cierra la lectura
validada antes de abrir la escritura. El contrato presupone que nadie cambia
el archivo durante la operación; este esquema no ofrece bloqueo ni
atomicidad frente a modificaciones concurrentes.

**EN:** This routine validates, but does not open the file for appending or
turn a permission error into absence. For `append_text`, close the validated
read before opening the write. The contract assumes no one changes the file
during the operation; this sketch provides no locking or atomicity against
concurrent modifications.

**ES:** Una implementación con salida incremental debe verificar **todo**
el texto nuevo antes de truncar o anexar; puede usar dos pasadas sobre una
entrada estable o preparar una copia temporal. Contabiliza ese trabajo,
almacenamiento y limpieza. Si falla una escritura ya iniciada, puede quedar
contenido parcial y se informa el fallo.

**EN:** An implementation with incremental output must verify **all** new
text before truncating or appending; it may use two passes over stable input
or prepare a temporary copy. Count that work, storage, and cleanup. If a
started write fails, partial content may remain and the failure is reported.

## 4. Fixtures y validación / Fixtures and validation

**ES:** Copia los fixtures canónicos de la
[especificación](../core/text/14_Input_Output.md) al submódulo y conserva
sus bytes; una regla local de Git equivalente a `eol=lf` evita conversiones
de checkout. `invalid_utf8.hex` se convierte a los bytes exactos `c3 28`
en un directorio temporal, no se interpreta como texto a decodificar.

**EN:** Copy canonical fixtures from the
[specification](../core/text/14_Input_Output.md) into the submodule and
preserve their bytes; a local Git rule equivalent to `eol=lf` avoids checkout
conversion. Convert `invalid_utf8.hex` to the exact bytes `c3 28` in a
temporary directory; do not interpret those characters as the text to decode.

**ES:** Comprueba contenido y bytes, ausencia de saltos o BOM agregados,
archivo ausente, errores de permisos reproducibles y UTF-8 inválido o
incompleto. Para anexado inválido, compara los bytes antes y después. Ejecuta
las pruebas desde rutas independientes del directorio de trabajo y deja
que el runner limpie las salidas temporales.

**EN:** Check content and bytes, absence of added newlines or BOM, missing
file, reproducible permission errors, and invalid or incomplete UTF-8. For
invalid append, compare bytes before and after. Run tests with paths
independent of the working directory and let the runner clean temporary
outputs.
