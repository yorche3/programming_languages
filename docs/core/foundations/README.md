---
layout: default
title: Fundamentos / Foundations
description: Índice de la sección de fundamentos / Index for the foundations section
nav_order: 1
parent: Core
has_children: true
---

# 🚀 Fundamentos / Foundations

> [← Volver a Core](../README.md)  
> [↑ Volver al inicio / Back to home](../../index.md)

---

## 📖 Descripción / Description

**ES:** Esta sección reúne los conceptos esenciales para empezar a trabajar con diferentes lenguajes de programación. Cubre desde el programa más básico hasta algoritmos numéricos en tres enfoques progresivos.

**EN:** This section brings together the essential concepts to start working with different programming languages. It covers everything from the most basic program to numerical algorithms in three progressive approaches.

**ES:** Cada especificación enlaza lecturas para sus conceptos. Por ejemplo,
[*Think Python*, 3.ª edición](https://allendowney.github.io/ThinkPython/index.html)
introduce programación con ejemplos en Python; [*Discrete Mathematics: An
Open Introduction*, 4.ª edición](https://discrete.openmathbooks.org/dmoi4/frontmatter.html)
complementa las bases matemáticas. Ambos se pueden consultar en línea. Los
ejemplos de un lenguaje no imponen su sintaxis ni sustituyen la documentación
del lenguaje elegido o el contrato de este repositorio.

**EN:** Each specification links readings for its concepts. For example,
[*Think Python*, 3rd edition](https://allendowney.github.io/ThinkPython/index.html)
introduces programming with Python examples; [*Discrete Mathematics: An
Open Introduction*, 4th edition](https://discrete.openmathbooks.org/dmoi4/frontmatter.html)
complements the mathematical foundations. Both can be read online. Examples
in one language do not impose its syntax or replace the chosen language's
documentation or this repository's contract.

---

## Dependencias y validación / Dependencies and validation

**ES:** En Foundations, el programa o módulo que se aprende usa únicamente
la biblioteca estándar del lenguaje, sin dependencias externas para su
implementación. La restricción no se extiende a las herramientas que ejecutan
las pruebas:

**EN:** In Foundations, the program or module being learned uses only the
language's standard library, with no external implementation dependencies.
This restriction does not extend to the tools that run tests:

| Módulos / Modules | Validación / Validation | Dependencias / Dependencies |
|---|---|---|
| [01 Hello World](01_Hello_World.md) y / and [02 Hello User](02_Hello_User.md) | Comprobar la salida solicitada / Check the requested output | Implementación con biblioteca estándar; no se exige framework de pruebas / Standard-library implementation; no test framework required |
| [03 Calculator](03_Unit_Test_Calculator.md) y / and [04 Numbers](04_Numbers.md) | Pruebas unitarias de las operaciones / Unit tests for operations | Implementación con biblioteca estándar; se permite biblioteca o framework de pruebas, incluso externo / Standard-library implementation; a testing library or framework, including an external one, is allowed |

**ES:** Por ejemplo, `unittest` de Python y JUnit de Java sirven para ejecutar
aserciones; ninguno reemplaza las operaciones educativas de Calculator.
Las pruebas comienzan con casos sencillos y aumentan según lo que requiera
cada módulo.

**EN:** For example, Python's `unittest` and Java's JUnit run assertions;
neither replaces Calculator's educational operations. Tests begin with simple
cases and grow as each module requires.

---

## 📁 Especificaciones / Specifications

| Documento | Estado | Tema |
|-----------|--------|------|
| [`01_Hello_World.md`](01_Hello_World.md) | ✅ | Primer programa / First program |
| [`02_Hello_User.md`](02_Hello_User.md) | ✅ | Entrada y salida / Input and output |
| [`03_Unit_Test_Calculator.md`](03_Unit_Test_Calculator.md) | ✅ | Pruebas unitarias / Unit tests |
| [`04_Numbers.md`](04_Numbers.md) | ✅ | Algoritmos numéricos / Numerical algorithms |

> **ES:** Estado de implementación: **50/50 submódulos registrados en `.gitmodules`** tienen los 4 módulos homologados bajo `core/foundations/`. Foundations está completada; la siguiente fase es `core/algorithms/`.
> **EN:** Implementation status: **50/50 submodules registered in `.gitmodules`** have all 4 modules standardized under `core/foundations/`. Foundations is complete; the next phase is `core/algorithms/`.

---

## 🔢 Flujo recomendado / Recommended flow

1. `01_Hello_World.md`
2. `02_Hello_User.md`
3. `03_Unit_Test_Calculator.md`
4. `04_Numbers.md`

---

## ▶️ Siguiente / Next

👉 Después de completar los fundamentos, continúa con [`../algorithms/`](../algorithms/README.md) y [`../text/`](../text/).  
👉 After completing the foundations, continue with [`../algorithms/`](../algorithms/README.md) and [`../text/`](../text/).

---

*[← Volver a Core](../README.md) | [↑ Inicio](../../index.md)*