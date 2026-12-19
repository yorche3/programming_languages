---
layout: default
title: 02 — Hello User
description: Segunda especificación / Second specification — Interacción con el usuario
nav_order: 2
parent: Fundamentos / Foundations
grand_parent: Core
---

# 🚀 02 — Hello User

> [← Volver a 01_Hello_World](01_Hello_World.md)  
> [↑ Volver a inicio / Back to home](../../index.md)

---

## 🎯 Objetivo / Objective

| Español | English |
|---------|---------|
| Declarar y usar variables para interactuar con el usuario: solicitar entrada por consola, almacenarla en una variable y mostrar un mensaje personalizado utilizando las funciones/métodos de la biblioteca estándar del lenguaje. | Declare and use variables to interact with the user: ask for console input, store it in a variable, and display a personalized message using the language's standard library functions/methods. |

## 🧭 Cómo leer este módulo / How to read this module

**ES:** Después de [Hello World](01_Hello_World.md), sigue el flujo de
entrada y salida del fundamento y compara el ejemplo con el contrato. El
README del lenguaje contiene sus comandos; la
[auditoría 02](../../audits/02_Audited_Hello_User.md) registra lo verificado y
las adaptaciones aceptadas.

**EN:** After [Hello World](01_Hello_World.md), follow the input/output flow
in the foundation and compare the example with the contract. The language
README contains its commands; [audit 02](../../audits/02_Audited_Hello_User.md)
records what was verified and accepted adaptations.

## 🧠 Fundamento teórico y modelo conceptual / Theoretical foundation and conceptual model

**ES:** A diferencia del mensaje fijo de 01, aquí el programa recibe datos
del exterior. El prompt indica qué se solicita; la lectura obtiene una línea
y `name` conserva ese texto para construir el saludo. La entrada y la salida
cruzan la frontera entre el programa y su entorno.

**EN:** Unlike the fixed message in 01, this program receives external data.
The prompt indicates what is requested; input reads a line and `name` retains
that text for the greeting. Input and output cross the boundary between the
program and its environment.

```text
Consola / console       Programa / program              Consola / console
    John  ----------->  name = "John"  ------------->  Hello, John!
        entrada / input                salida / output
```

**ES:** Primero aparece `Enter your name: `; con la línea `John`, el valor
almacenado se inserta entre `Hello, ` y `!`. Así se distingue el dato
introducido de los fragmentos fijos. El programa espera la línea: antes de
recibirla no puede formar el saludo. El ejemplo ilustra una interacción, no
una medida de velocidad ni una política para entrada ausente.

**EN:** First `Enter your name: ` appears; given the line `John`, the stored
value is inserted between `Hello, ` and `!`. This distinguishes entered data
from fixed fragments. The program waits for the line: it cannot form the
greeting before receiving it. The example illustrates an interaction, not a
speed measurement or a policy for absent input.

---

## 📝 Especificación / Specification

### 📋 Enunciado / Problem Statement

| Español | English |
|---|---|
| Crear un proyecto de nombre `hello_user` cuyo contenido sea un solo archivo (`hello_user.ext` / `HelloUser.ext`) que solicite al usuario su nombre, lo almacene en una variable `name`, y luego muestre "Hello, {name}!" en la consola. | Create a project named `hello_user` with a single file (`hello_user.ext` or `HelloUser.ext`) that asks the user for their name, stores it in a variable `name`, and then displays "Hello, {name}!" in the console. |

### Entrada / Input

Una línea de texto ingresada por el usuario (nombre del usuario).
*A single line of text entered by the user (user's name).*  

### Salida esperada / Expected Output

```text
Enter your name: John
Hello, John!
```

> **📝 Nota histórica / Historical note — 2026-10-14:** esta especificación pedía antes el prompt `What is your name?`. El texto correcto del módulo es **`Enter your name: `**, que es lo que implementan los lenguajes; el criterio de la auditoría de `hello_user` se corrigió a esa cadena.
>
> **EN:** This specification previously asked for the `What is your name?` prompt. The module's correct text is **`Enter your name: `**, which is what the languages implement; the `hello_user` audit criterion was corrected to that string.

> **ES:** Reemplaza "John" por cualquier nombre que ingrese el usuario.  
> **EN:** Replace "John" with whatever name the user enters.

### 💡 Ejemplo / Example

#### Pseudocódigo / Pseudocode

```pseudocode
ask "Enter your name: "
store user's answer/input in variable 'name'
show "Hello, " + name + "!"
```

#### Python

```python
# hello_user.py
name = input("Enter your name: ")
print("Hello, " + name + "!")
```

#### Java

```java
// HelloUser.java
import java.util.Scanner;

public class HelloUser {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        System.out.print("Enter your name: ");
        String name = scanner.nextLine();
        System.out.println("Hello, " + name + "!");
    }
}
```

---

## 🧪 Casos de prueba / Test Cases

**ES:** El ejemplo separa la entrada del texto producido; no exige crear una
suite para este módulo. **EN:** The example separates input from produced
text; it does not require creating a test suite for this module.

| Caso / Case | Entrada / Input | Resultado / Result |
|---|---|---|
| Saludo / Greeting | `John` | Prompt `Enter your name: `; saludo / greeting `Hello, John!` |

## ✅ Criterios de aceptación / Acceptance Criteria

- [ ] **ES:** El programa se ejecuta sin errores y muestra el mensaje exacto: el prompt `Enter your name: ` y, con la entrada `John`, `Hello, John!`.
      **EN:** The program runs without errors and displays the exact prompt `Enter your name: ` and, given `John`, `Hello, John!`.
- [ ] **ES:** El programa usa únicamente la biblioteca estándar del lenguaje, sin dependencias externas para su implementación. Se verifica la salida; no se exige un framework de pruebas.
      **EN:** The program uses only the language's standard library, with no external implementation dependencies. Its output is checked; no test framework is required.
- [ ] **ES:** El archivo fuente sigue la convención de nombre del lenguaje (`hello_user.ext` o `HelloUser.ext`, donde `.ext` es la extensión propia del lenguaje).
      **EN:** The source file follows the language's naming convention (`hello_user.ext` or `HelloUser.ext`, where `.ext` is the language-specific extension).

## 📂 Ubicación esperada / Expected Location

```text
programming_languages/
└── {language}/
    └── core/
        └── foundations/
            └── hello_user/
                ├── hello_user.ext    # Código fuente / Source code (.ext = extensión del lenguaje / language extension)
                └── README.md         # Instrucciones específicas (opcional)
```

---

## 📚 Referencias / References

| Fuente / Source | Aporte / Contribution |
|---|---|
| Allen B. Downey, [*Think Python*, 3.ª ed., cap. 5](https://allendowney.github.io/ThinkPython/chap05.html) | Entrada del usuario y cadenas, con ejemplos en Python / User input and strings, with Python examples |
| [Hello World](01_Hello_World.md) | Ejecución y salida fija / Execution and fixed output |
| [Auditoría 02 / Audit 02](../../audits/02_Audited_Hello_User.md) | Evidencia y adaptaciones registradas / Recorded evidence and adaptations |

## ▶️ Siguiente / Next

👉 Sigue con [03_Unit_Test_Calculator.md](03_Unit_Test_Calculator.md) — Pruebas unitarias con operaciones aritméticas básicas.  
👉 Continue with [03_Unit_Test_Calculator.md](03_Unit_Test_Calculator.md) — Unit testing with basic arithmetic operations.

---

*[← Volver a 01_Hello_World](01_Hello_World.md) | [↑ Inicio](../../index.md)*
