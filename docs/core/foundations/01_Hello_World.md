---
layout: default
title: 01 — Hello World
description: Primera especificación / First specification — Hello World en cualquier lenguaje
nav_order: 1
parent: Fundamentos / Foundations
grand_parent: Core
---

# 🚀 01 — Hello World

> [← Volver al ROADMAP / Back to ROADMAP](../../ROADMAP.md)  
> [↑ Volver a inicio / Back to home](../../index.md)

---

## 🎯 Objetivo / Objective

| Español | English |
|---------|---------|
| Escribir un programa básico que imprime un saludo con el nombre del lenguaje en la consola para familiarizarse con la sintaxis fundamental, la configuración del entorno y la ejecución del código. | Write a basic program that prints a greeting with the language name to the console to get familiar with fundamental syntax, environment setup, and code execution. |

## 🧭 Cómo leer este módulo / How to read this module

**ES:** Empieza aquí para comprobar que puedes preparar y ejecutar un
programa en el lenguaje elegido. El fundamento explica el recorrido hasta la
consola; la especificación y los criterios fijan el mensaje requerido. Para
los comandos concretos, consulta el README del módulo del lenguaje. La
[auditoría 01](../../audits/01_Audited_Hello_World.md) registra el pase ya
realizado y sus adaptaciones.

**EN:** Start here to check that you can prepare and run a program in your
chosen language. The foundation explains the path to the console; the
specification and criteria define the required message. For actual commands,
see the language module's README. [Audit 01](../../audits/01_Audited_Hello_World.md)
records the completed review and its adaptations.

## 🧠 Fundamento teórico y modelo conceptual / Theoretical foundation and conceptual model

**ES:** El código fuente es texto escrito según las reglas de un lenguaje.
Las herramientas del lenguaje lo preparan y ejecutan; según el lenguaje,
puede existir un paso de compilación o ejecutarse mediante un intérprete.
El programa envía texto a la salida de consola y termina. Esta prueba mínima
separa problemas del entorno de otros conceptos que se estudiarán después.

**EN:** Source code is text written according to a language's rules. The
language tools prepare and run it; depending on the language, there may be a
compilation step or execution through an interpreter. The program sends text
to console output and ends. This minimal exercise helps separate environment
problems from concepts introduced later.

```text
hello_world.ext -> herramientas / tools -> programa / program -> consola / console
                                                              Hello, World! from Python!
```

**ES:** En el ejemplo se elige Python, se ejecuta el programa y se compara el
mensaje visible con el texto requerido, incluidos signos y nombre del
lenguaje. No hay entrada ni un algoritmo dependiente del tamaño de datos;
la comprobación enseña ejecución y salida, no una cota de complejidad.

**EN:** In the example, Python is chosen, the program is run, and the visible
message is compared with the required text, including punctuation and
language name. There is no input or algorithm whose size varies here; the
exercise teaches execution and output, not a complexity bound.

---

## 📝 Especificación / Specification

### 📋 Enunciado / Problem Statement

| Español | English |
|---|---|
| Crear un proyecto de nombre `hello_world` cuyo contenido sea un solo archivo (`hello_world.ext` / `HelloWorld.ext`) que imprima "Hello, World! from {Nombre del Lenguaje}!" en la consola y finalice. | Create a project named `hello_world` with a single file (`hello_world.ext` or `HelloWorld.ext`) that prints "Hello, World! from {Language Name}!" to the console and ends. |

### Entrada / Input

Ninguna (no requiere entrada del usuario).  
*None (no user input required).*

### Salida esperada / Expected Output

```text
Hello, World! from Python!
```

> **ES:** Reemplaza "Python" por el nombre del lenguaje que estés implementando.  
> **EN:** Replace "Python" with the name of the language you are implementing.

### 💡 Ejemplo / Example

#### Pseudocódigo / Pseudocode

```pseudocode
show "Hello, World! from Pseudocode!"
```

#### Python

```python
# hello_world.py
print("Hello, World! from Python!")
```

#### Java

```java
// HelloWorld.java
public class HelloWorld {
    public static void main(String[] args) {
        System.out.println("Hello, World! from Java!");
    }
}
```

---

## 🧪 Casos de prueba / Test Cases

**ES:** Este caso representa la salida exigida, no añade una suite obligatoria.
**EN:** This case represents the required output; it does not add a mandatory test suite.

| Caso / Case | Entrada / Input | Resultado / Result |
|---|---|---|
| Ejecución con Python / Python execution | Ninguna / None | `Hello, World! from Python!` |

## ✅ Criterios de aceptación / Acceptance Criteria

- [ ] **ES:** El programa se ejecuta sin errores y muestra el mensaje exacto.
      **EN:** The program runs without errors and displays the exact message.
- [ ] **ES:** El programa usa únicamente la biblioteca estándar del lenguaje, sin dependencias externas para su implementación. Se verifica la salida; no se exige un framework de pruebas.
      **EN:** The program uses only the language's standard library, with no external implementation dependencies. Its output is checked; no test framework is required.
- [ ] **ES:** El archivo fuente sigue la convención de nombre del lenguaje (`hello_world.ext` o `HelloWorld.ext`, donde `.ext` es la extensión propia del lenguaje).
      **EN:** The source file follows the language's naming convention (`hello_world.ext` or `HelloWorld.ext`, where `.ext` is the language-specific extension).

## 📂 Ubicación esperada / Expected Location

```text
programming_languages/
└── {language}/
    └── core/
        └── foundations/
            └── hello_world/
                ├── hello_world.ext   # Código fuente / Source code (.ext = extensión del lenguaje / language extension)
                └── README.md         # Instrucciones específicas (opcional)
```

---

## 📚 Referencias / References

| Fuente / Source | Aporte / Contribution |
|---|---|
| Allen B. Downey, *Think Python*, 3.ª ed., [cap. 1](https://allendowney.github.io/ThinkPython/chap01.html) y / and [cap. 3](https://allendowney.github.io/ThinkPython/chap03.html) | Introducción a valores, funciones y salida, con ejemplos en Python / Introduction to values, functions, and output, with Python examples |
| [Auditoría 01 / Audit 01](../../audits/01_Audited_Hello_World.md) | Evidencia y adaptaciones registradas / Recorded evidence and adaptations |
| [Inicio de proyectos / Project initialization](../00_Project_Initialization_Guide.md) | Preparación por lenguaje / Per-language setup |

## ▶️ Siguiente / Next

👉 Sigue con [`02_Hello_User.md`](02_Hello_User.md) — Agregar interacción con el usuario (nombre, entrada/salida).  
👉 Continue with [`02_Hello_User.md`](02_Hello_User.md) — Add user interaction (name, input/output).

---

*[← Volver al ROADMAP](../../ROADMAP.md) | [↑ Inicio](../../index.md)*
