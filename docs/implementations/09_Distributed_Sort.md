---
layout: default
title: Guía 09 — Distributed Sort
nav_exclude: true
---

# 09 — Distributed Sort: referencias y variantes / References and variants

**ES:** Esta guía complementa la [especificación](../core/algorithms/09_Distributed_Sort.md).
Las alternativas explican otras decisiones algorítmicas: no sustituyen las
referencias ni añaden requisitos. El módulo está planificado; no se atribuyen
implementaciones o resultados de pruebas a los lenguajes.

**EN:** This guide complements the [specification](../core/algorithms/09_Distributed_Sort.md).
Alternatives explain other algorithmic decisions: they do not replace the
references or add requirements. The module is planned; no implementations or
test results are attributed to languages.

## 1. Referencia y alternativas / Reference and alternatives

| Algoritmo / Algorithm | Referencia requerida / Required reference | Alternativas informativas / Informational alternatives |
|---|---|---|
| Counting | Conteo acumulado, salida estable de derecha a izquierda / Prefix counts, stable right-to-left output | Reconstruir por frecuencias para claves simples, sin estabilidad observable; desplazar el rango para negativos / Frequency reconstruction for simple keys, without observable stability; offset the range for negatives |
| Radix | LSD decimal, conteo estable por dígito / Decimal LSD, stable counting per digit | MSD o distintas bases; requieren analizar su orden y costes / MSD or other bases; their ordering and costs require separate analysis |
| Bucket | `n` intervalos, inserción propia por cubeta / `n` intervals, own insertion sort per bucket | Otras particiones o tamaños de cubeta y otro ordenamiento interno / Other partitions or bucket counts and internal sorts |
| Shell | Brechas `floor(gap / 2)` hasta `1` / Halving gaps down to `1` | Otras secuencias de brechas, con otras cotas / Other gap sequences with different bounds |

**ES:** Las alternativas con negativos no amplían el dominio común acordado
para este módulo. La estabilidad se comprueba por la construcción del
algoritmo: las cuatro funciones públicas reciben enteros, por lo que dos
iguales no exponen su identidad.

**EN:** Alternatives supporting negatives do not expand this module's agreed
common domain. Stability is checked through algorithm construction: the four
public functions take integers, so equal integers do not expose identity.

### Costes de referencia / Reference costs

**ES:** Documenta primero el peor caso: Counting `O(n + k)` con
`k = max + 1`; Radix `O(n + d(n + b))` con base decimal y `d` pasadas;
Bucket y Shell `O(n²)`. Para `n >= 2`, Counting y Radix también tienen esas
cotas inferiores para los parámetros indicados. Las cotas dependen de acceso
indexado, aritmética elemental y operaciones de almacenamiento de coste
constante o amortizado cuando corresponda.

**EN:** Document the worst case first: Counting `O(n + k)` with `k = max + 1`;
Radix `O(n + d(n + b))` with decimal base and `d` passes; Bucket and Shell
`O(n²)`. For `n >= 2`, Counting and Radix also have those lower bounds for the
stated parameters. The bounds depend on indexed access, elementary arithmetic,
and constant or amortized constant-time storage operations where applicable.

## 2. Adaptaciones por lenguaje / Language adaptations

**ES:** Las opciones de representación son un eje distinto de elegir otro
algoritmo. Un array mutable puede actualizarse; una secuencia inmutable puede
devolver una nueva. Cuenta también las copias y la pila reales: el espacio
`O(1)` de Shell describe el trabajo in-place, no una copia de entrada.
`count` y las cubetas pueden usar almacenamiento auxiliar apropiado, pero
los recorridos, el conteo, la distribución y la inserción dentro de cubetas
son propios; no se usa un ordenamiento de biblioteca.

**EN:** Representation choices are separate from choosing a different
algorithm. A mutable array can be updated; an immutable sequence can return a
new one. Count actual copies and stack use too: Shell's `O(1)` space describes
in-place work, not an input copy. Counts and buckets may use suitable auxiliary
storage, but traversal, counting, distribution, and insertion inside buckets
are own code; no library sort is used.

**ES:** La fórmula de cubetas y los acumulados son enteros matemáticos. En
tipos acotados, evita desbordar `max + 1`, productos, índices y la siguiente
potencia decimal; documenta el método utilizado. Un rango grande exige memoria
proporcional al máximo en la referencia de Counting. Una entrada vacía es
distinta de la ausencia y los valores negativos están fuera del dominio común.

**EN:** The bucket formula and prefix sums use mathematical integers. With
bounded types, avoid overflowing `max + 1`, products, indices, and the next
decimal power; document the method. A large range needs memory proportional to
the maximum in the Counting reference. Empty input differs from absence, and
negative values are outside the common domain.

## 3. Validación / Validation

**ES:** Ejecuta los casos comunes y específicos de la especificación. Revisa
la pasada estable, los valores iguales y descendentes en una misma cubeta, el
último intervalo, el fin de las brechas en `1` y que no se sustituyan algoritmos
por biblioteca. La cota de peor caso se justifica revisando el algoritmo y la
representación, no con el tiempo de un caso aislado.
En el README declara representación, mutabilidad, indicador, aritmética segura,
costes y variantes idiomáticas realmente usadas.

**EN:** Run the specification's shared and specific cases. Review the stable
pass, equal and descending values in one bucket, the last interval, the gap
ending at `1`, and that no algorithm is replaced with a library. Justify the
worst-case bound by reviewing the algorithm and representation, not by timing
a single example. The README states the actual
representation, mutability, indicator, safe arithmetic, costs, and idiomatic
adaptations.
