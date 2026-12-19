---
layout: default
title: 03 — Unit Testing
description: Tercera especificación / Third specification — Pruebas unitarias con operaciones aritméticas básicas
nav_order: 3
parent: Fundamentos / Foundations
grand_parent: Core
---

# 🚀 03 — Unit Testing

> [← Volver a 02_Hello_User](02_Hello_User.md)  
> [↑ Volver a inicio / Back to home](../../index.md)

---

## 🎯 Objetivo / Objective

| Español | English |
|---------|---------|
| Implementar un módulo `calculator` con operaciones aritméticas básicas (`addition`, `subtraction`, `multiplication`, `division`, `modulus`) utilizando implementaciones intuitivas y educativas, y validar su correctitud mediante pruebas unitarias, creando una estructura base tipo biblioteca para futuros desarrollos. | Implement a `calculator` module with basic arithmetic operations (`addition`, `subtraction`, `multiplication`, `division`, `modulus`) using intuitive and educational implementations, and validate their correctness through unit tests, creating a base library-style structure for future development. |

## 🧭 Cómo leer este módulo / How to read this module

**ES:** Tras [Hello User](02_Hello_User.md), el interés pasa de la
interacción por consola a funciones que pueden comprobarse por separado.
Empieza con el ejemplo de cálculo y la aserción del fundamento; después revisa
las operaciones, ejemplos y criterios. El README del lenguaje explica cómo
ejecutar su suite. La [auditoría 03](../../audits/03_Audited_Unit_Test_Calculator.md)
documenta el pase realizado; no sustituye esta especificación.

**EN:** After [Hello User](02_Hello_User.md), the focus moves from console
interaction to functions that can be checked separately. Start with the
worked calculation and assertion in the foundation, then review operations,
examples, and criteria. The language README explains how to run its suite.
[Audit 03](../../audits/03_Audited_Unit_Test_Calculator.md) records the
completed review; it does not replace this specification.

## 🧠 Fundamento teórico y modelo conceptual / Theoretical foundation and conceptual model

**ES:** Una función recibe valores, realiza una operación y devuelve un
resultado. Una prueba unitaria prepara entradas conocidas, ejecuta una unidad
pequeña y compara el resultado obtenido con uno esperado mediante una
**aserción**. Si difieren, la prueba falla; que los casos elegidos pasen no
demuestra por sí solo el comportamiento para toda entrada posible.

**EN:** A function receives values, performs an operation, and returns a
result. A unit test prepares known inputs, runs a small unit, and compares
the actual result with an expected value using an **assertion**. A difference
fails the test; passing the chosen cases alone does not prove behavior for
every possible input.

```text
Prueba / test:  (3, 4) -> multiplication -> 12
                                           |
                               comparar con / compare with
                                           12 -> pasa / passes
```

**ES:** Para enteros no negativos, multiplicar `3` por `4` equivale a sumar
cuatro grupos de tres. El acumulador empieza en cero y tras cada paso contiene
la suma de los grupos ya procesados:

**EN:** For nonnegative integers, multiplying `3` by `4` adds four groups of
three. The accumulator starts at zero and after each step holds the sum of
the groups already processed:

```text
Grupos / groups:       0 -> 1 -> 2 -> 3 -> 4
Acumulador / total:    0 -> 3 -> 6 -> 9 -> 12
```

**ES:** Para dividir `10` entre `3`, la resta repetida produce los restos
`10 -> 7 -> 4 -> 1` y el contador `0 -> 1 -> 2 -> 3`. En cada paso se
conserva `10 = 3 × contador + resto`. Al quedar `1 < 3`, el cociente es
`3` y el módulo es `1`; también se obtiene como `10 - 3 × 3`. Con dividendo
entero no negativo y divisor entero positivo, cada resta reduce el resto y el
proceso termina.

**EN:** To divide `10` by `3`, repeated subtraction yields remainders
`10 -> 7 -> 4 -> 1` and counts `0 -> 1 -> 2 -> 3`. Every step preserves
`10 = 3 × count + remainder`. Once `1 < 3`, the quotient is `3` and the
modulus is `1`; it is also `10 - 3 × 3`. With a nonnegative integer dividend
and a positive integer divisor, each subtraction reduces the remainder and
the process terminates.

**ES:** Bajo esos supuestos y aritmética de coste constante, multiplicar
realiza `b` sumas y dividir realiza `floor(a / b)` restas; módulo incluye
ambas operaciones. Estos ejemplos no definen el comportamiento para signos
distintos ni división por cero. La [auditoría 03](../../audits/03_Audited_Unit_Test_Calculator.md)
registra que la división por cero quedó fuera de su capa del módulo.

**EN:** Under those assumptions and constant-cost arithmetic, multiplication
performs `b` additions and division performs `floor(a / b)` subtractions;
modulus includes both operations. These examples do not define behavior for
other signs or division by zero. [Audit 03](../../audits/03_Audited_Unit_Test_Calculator.md)
records that division by zero was outside its module layer.

---

## 📝 Especificación / Specification

### 📋 Enunciado / Problem Statement

| Español | English |
|---|---|
| Crear un proyecto dentro de un directorio `unit_test` con un módulo `calculator` (clase/namespace) que contenga los métodos `addition(a, b)`, `subtraction(a, b)`, `multiplication(a, b)`, `division(a, b)` y `modulus(a, b)` con implementaciones intuitivas/educativas, junto con un conjunto de pruebas unitarias que verifiquen su correcto funcionamiento. | Create a project inside a `unit_test` directory with a `calculator` module (class/namespace) containing `addition(a, b)`, `subtraction(a, b)`, `multiplication(a, b)`, `division(a, b)` and `modulus(a, b)` methods with intuitive/educational implementations, along with a set of unit tests that verify their correct behavior. |

#### Implementaciones esperadas / Expected implementations

| Operación / Operation | Implementación educativa / Educational implementation |
|-----------|-------------------------|
| `addition(a, b)` | Suma directa (`a + b`) / Direct addition (`a + b`) |
| `subtraction(a, b)` | Resta directa (`a - b`) / Direct subtraction (`a - b`) |
| `multiplication(a, b)` | Suma repetitiva: sumar `a` consigo mismo `b` veces / Repeated addition: add `a` to itself `b` times |
| `division(a, b)` | Resta repetitiva: contar cuántas veces cabe `b` en `a` / Repeated subtraction: count how many times `b` fits in `a` |
| `modulus(a, b)` | Obtener el resto de `a ÷ b` usando `division` y `multiplication` / Obtain the remainder of `a ÷ b` using `division` and `multiplication` |

> **ES:** Estas implementaciones educativas sientan las bases para entender cómo se construyen operaciones complejas a partir de operaciones simples, concepto que se explorará a fondo en el siguiente módulo (`04_Numbers.md`).  
> **EN:** These educational implementations lay the groundwork for understanding how complex operations are built from simple ones, a concept that will be explored in depth in the next module (`04_Numbers.md`).

### Entrada / Input

Ninguna (no requiere entrada del usuario; las pruebas definen sus propios valores).
*None (no user input required; tests define their own values).*

### Salida esperada / Expected Output

**ES:** Ejemplo ilustrativo de informe, no salida de una ejecución registrada.
**EN:** Illustrative report, not output from a recorded run.

```
Tests run: 5, Passed: 5, Failed: 0
```

> **ES:** La salida exacta depende del framework/biblioteca de pruebas del lenguaje (como `unittest` en Python, `JUnit` en Java, etc.), pero todas las pruebas deben pasar.  
> **EN:** The exact output depends on the language's test framework/library (like `unittest` in Python, `JUnit` in Java, etc.), but all tests must pass.

### 💡 Ejemplo / Example

**ES:** El pseudocódigo y los ejemplos cubren los casos mostrados abajo.
Con divisor cero y dividendo no negativo, los bucles de división del
pseudocódigo y Java no terminan porque restar cero no reduce el dividendo.
El ejemplo Python lanza una excepción para ese caso. Esto ilustra una
diferencia existente, no establece una política común.

**EN:** The pseudocode and examples cover the cases shown below. With a zero
divisor and nonnegative dividend, the pseudocode and Java division loops do
not terminate because subtracting zero does not reduce the dividend. The
Python example raises an exception in that case. This illustrates an existing
difference, not a common policy.

#### Pseudocódigo / Pseudocode

```pseudocode
container calculator
    .- addition(a, b)
        return a + b

    .- subtraction(a, b)
        return a - b

    .- multiplication(a, b)
        result = 0
        for i = 1 to b
            result = addition(result, a)
        return result

    .- division(a, b)
        // Division by zero is not implemented in this example
        quotient = 0
        while a >= b
            a = subtraction(a, b)
            quotient = addition(quotient, 1)
        return quotient

    .- modulus(a, b)
        q = division(a, b)
        p = multiplication(q, b)
        return subtraction(a, p)
end container
```

```pseudocode
suite calculator_test extends TestBase
    .- test_addition
        assert addition(2, 3) == 5

    .- test_subtraction
        assert subtraction(5, 2) == 3

    .- test_multiplication
        assert multiplication(3, 4) == 12

    .- test_division
        assert division(10, 3) == 3

    .- test_modulus
        assert modulus(10, 3) == 1
end suite
```

```pseudocode
runner run_tests
    execute calculator_test
    show report
end runner
```

> **ES:** `calculator_test` agrupa todas las pruebas del módulo `calculator`. La cláusula `extends TestBase` indica que la suite se adapta o hereda de la biblioteca/framework de pruebas del lenguaje (ej: `unittest.TestCase` en Python, `junit.framework.TestCase` en Java). Cada función/método `test_*` puede tener una o más aserciones. `run_tests` es el punto de entrada que ejecuta todas las suites y muestra el resumen (se crea solo en caso de que el lenguaje no lo incluya).  
> **EN:** `calculator_test` groups all tests for the `calculator` module. The `extends TestBase` clause indicates that the suite adapts or inherits from the language's testing library/framework (e.g., `unittest.TestCase` in Python, `junit.framework.TestCase` in Java). Each `test_*` function/method can have one or more assertions. `run_tests` is the entry point that executes all suites and shows the summary (created only if the language doesn't include it).

#### Python

```python
# src/calculator.py
class Calculator:
    @staticmethod
    def addition(a, b):
        return a + b

    @staticmethod
    def subtraction(a, b):
        return a - b

    @staticmethod
    def multiplication(a, b):
        result = 0
        for _ in range(b):
            result = Calculator.addition(result, a)
        return result

    @staticmethod
    def division(a, b):
        if b == 0:
            raise ValueError("Division by zero")
        count = 0
        while a >= b:
            a = Calculator.subtraction(a, b)
            count += 1
        return count

    @staticmethod
    def modulus(a, b):
        if b == 0:
            raise ValueError("Division by zero")
        q = Calculator.division(a, b)
        p = Calculator.multiplication(q, b)
        return Calculator.subtraction(a, p)
```

```python
# test/test_calculator.py
import unittest
from src.calculator import Calculator

class TestCalculator(unittest.TestCase):
    def test_addition(self):
        self.assertEqual(Calculator.addition(2, 3), 5)

    def test_subtraction(self):
        self.assertEqual(Calculator.subtraction(5, 2), 3)

    def test_multiplication(self):
        self.assertEqual(Calculator.multiplication(3, 4), 12)

    def test_division(self):
        self.assertEqual(Calculator.division(10, 3), 3)

    def test_modulus(self):
        self.assertEqual(Calculator.modulus(10, 3), 1)

if __name__ == "__main__":
    unittest.main()
```

#### Java

**ES:** El ejemplo de pruebas usa JUnit, un framework externo permitido para
verificar resultados. La calculadora implementa las operaciones por sí misma
sin depender de JUnit; consulta la regla común en
[Foundations](README.md).

**EN:** The test example uses JUnit, an external framework permitted for
checking results. The calculator implements its operations itself without
depending on JUnit; see the shared rule in [Foundations](README.md).

```java
// src/Calculator.java
public class Calculator {
    public static int addition(int a, int b) {
        return a + b;
    }

    public static int subtraction(int a, int b) {
        return a - b;
    }

    public static int multiplication(int a, int b) {
        int result = 0;
        for (int i = 0; i < b; i++) {
            result = addition(result, a);
        }
        return result;
    }

    public static int division(int a, int b) {
        int count = 0;
        while (a >= b) {
            a = subtraction(a, b);
            count++;
        }
        return count;
    }

    public static int modulus(int a, int b) {
        int q = division(a, b);
        int p = multiplication(q, b);
        return subtraction(a, p);
    }
}
```

```java
// test/CalculatorTest.java
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class CalculatorTest {

    @Test
    public void testAddition() {
        assertEquals(5, Calculator.addition(2, 3));
    }

    @Test
    public void testSubtraction() {
        assertEquals(3, Calculator.subtraction(5, 2));
    }

    @Test
    public void testMultiplication() {
        assertEquals(12, Calculator.multiplication(3, 4));
    }

    @Test
    public void testDivision() {
        assertEquals(3, Calculator.division(10, 3));
    }

    @Test
    public void testModulus() {
        assertEquals(1, Calculator.modulus(10, 3));
    }
}
```

---

## 🧪 Casos de prueba / Test Cases

**ES:** Son los casos ya mostrados en la suite de ejemplo; cada operación se
comprueba frente a un resultado conocido. La presentación del informe depende
del runner.

**EN:** These are the cases already shown in the example suite; each operation
is checked against a known result. Report formatting depends on the runner.

| Operación / Operation | Entrada / Input | Resultado / Result |
|---|---|---|
| `addition` | `(2, 3)` | `5` |
| `subtraction` | `(5, 2)` | `3` |
| `multiplication` | `(3, 4)` | `12` |
| `division` | `(10, 3)` | `3` |
| `modulus` | `(10, 3)` | `1` |

## ✅ Criterios de aceptación / Acceptance Criteria

- [ ] **ES:** Las pruebas unitarias se ejecutan sin errores y verifican las 5 operaciones (`addition`, `subtraction`, `multiplication`, `division`, `modulus`).
      **EN:** Unit tests run without errors and verify all 5 operations (`addition`, `subtraction`, `multiplication`, `division`, `modulus`).
- [ ] **ES:** `multiplication` se implementa como suma repetitiva (no usa el operador `*`).
      **EN:** `multiplication` is implemented as repeated addition (does not use the `*` operator).
- [ ] **ES:** `division` se implementa como resta repetitiva (no usa el operador `/`).
      **EN:** `division` is implemented as repeated subtraction (does not use the `/` operator).
- [ ] **ES:** `modulus` se implementa usando `division` y `multiplication` (no usa el operador `%`).
      **EN:** `modulus` is implemented using `division` and `multiplication` (does not use the `%` operator).
- [ ] **ES:** El proyecto separa el código fuente (`src/`) de las pruebas (`test/`).
      **EN:** The project separates source code (`src/`) from tests (`test/`).
- [ ] **ES:** La implementación de `calculator` usa únicamente la biblioteca estándar del lenguaje, sin dependencias externas; la suite puede usar una biblioteca o framework de pruebas, incluso externo.
      **EN:** The `calculator` implementation uses only the language's standard library, with no external dependencies; the suite may use a testing library or framework, including an external one.

## 📂 Ubicación esperada / Expected Location

```text
programming_languages/
└── {language}/
    └── core/
        └── foundations/
            └── unit_test/
                └── calculator/
                    ├── src/
                    │   └── calculator.ext          # Código fuente / Source code
                    └── test/
                        ├── calculator_test.ext     # Suite de pruebas / Test suite
                        └── run_tests.ext           # Punto de entrada / Entry point
```

> **ES:** `calculator_test.ext` es la suite que contiene todas las pruebas. `run_tests.ext` es el punto de entrada que ejecuta las suites y muestra el resumen.  
> **EN:** `calculator_test.ext` is the suite containing all tests. `run_tests.ext` is the entry point that executes suites and shows the summary.

---

## 📚 Referencias / References

| Fuente / Source | Aporte / Contribution |
|---|---|
| Allen B. Downey, *Think Python*, 3.ª ed., [cap. 3](https://allendowney.github.io/ThinkPython/chap03.html) y / and [cap. 6](https://allendowney.github.io/ThinkPython/chap06.html) | Funciones, parámetros y valores de retorno, con ejemplos en Python / Functions, parameters, and return values, with Python examples |
| Gerard Meszaros, [*xUnit Test Patterns: Refactoring Test Code*](https://www.informit.com/store/xunit-test-patterns-refactoring-test-code-9780131495050), Addison-Wesley, 2007 | Preparación, ejecución y verificación de pruebas automatizadas; lectura complementaria / Automated test setup, execution, and verification; further reading |
| [Auditoría 03 / Audit 03](../../audits/03_Audited_Unit_Test_Calculator.md) | Evidencia y alcance del pase, incluida la división por cero / Review evidence and scope, including division by zero |
| [Numbers](04_Numbers.md) | Continuación hacia algoritmos numéricos / Continuation into numeric algorithms |

## ▶️ Siguiente / Next

👉 Sigue con [`04_Numbers.md`](04_Numbers.md) — Algoritmos numéricos recursivos e iterativos (Fibonacci, factorial, suma).  
👉 Continue with [`04_Numbers.md`](04_Numbers.md) — Recursive and iterative numerical algorithms (Fibonacci, factorial, sum).

---

*[← Volver a 02_Hello_User](02_Hello_User.md) | [↑ Inicio](../../index.md)*
