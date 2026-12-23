---
name: idiomatic_stub
description: Escribir firmas idiomáticas y esqueletos del módulo sin implementar algoritmos
role_catalog: docs/AGENT_ROLES.md
---

# Encargo — stub idiomático / Idiomatic stub assignment

**ES:** Usa el contexto y las reglas de
[apertura compartida](implementation.prompt.md). Este es el primer enfoque
del mismo agente; no ejecuta el enfoque de implementación por sí solo.
Llamado que lo abre: `genera {función/método/proc}` ([`README.md`](README.md)).
Rol principal: **Software Architect**, con criterio de Language-Specific SME
para firmas y representación.

**EN:** Use the context and shared opening rules in the implementation prompt.
This is the same agent's first approach; it does not automatically execute
implementation. Caller that opens it: `genera {function/method/proc}`
([`README.md`](README.md)). Principal role: **Software Architect**, with
relevant language judgement for signatures and representation.

## Objetivo / Objective

**ES:** Escribe en el módulo las firmas de funciones, métodos o procedimientos
idiomáticos que correspondan al pseudocódigo, con sus esqueletos. Es una guía
práctica de API además de código preparatorio: no es implementación ni
evidencia de que el algoritmo funciona. Si ya existe `contract_stub`, revisa
y completa solo lo que falta o es incompatible con el contrato.

**EN:** Write idiomatic function, method, or procedure signatures corresponding
to the pseudocode, with their skeletons, in the module. This is a practical API
reference and preparatory code, not implementation or evidence of algorithmic
correctness. If `contract_stub` exists, review and complete only missing or
contract-incompatible declarations.

## Procedimiento / Procedure

1. **ES:** Inspecciona especificación, fuentes, contrato existente, representación,
   build y bases del mismo lenguaje. Identifica operaciones obligatorias y
   helpers de inspección solo si están autorizados. No crea tipos de dominio
   si el módulo solo necesita funciones.
   **EN:** Inspect specification, sources, existing contract, representation,
   build, and same-language references. Identify required operations and only
   authorized inspection helpers. Do not create domain types for function-only
   modules.
2. **ES:** Declara firmas con los nombres, parámetros, tipos, retornos,
   mutabilidad y propiedad apropiados. Mantén el orden de implementación
   establecido en la especificación. Ubica el contrato donde el lenguaje lo
   exige; no obliga a una interfaz o despachador común.
   **EN:** Declare appropriately named and typed signatures, parameters,
   returns, mutability, and ownership. Follow specified implementation order
   and native contract placement; do not require a common interface or dispatcher.
3. **ES:** Completa cuerpos mínimos para compilar y enlazar cuando sea necesario,
   sin algoritmos. Usa el mecanismo de esqueleto compatible con lenguaje y fase;
   no introduce excepciones prohibidas, centinelas que colisionan ni valores
   presentados como resultados correctos. Declara explícitamente que los cuerpos
   están sin implementar. Si no hay un mecanismo compatible, pregunta y reporta
   el bloqueo, sin inventar una excepción al contrato.
   **EN:** Add minimal bodies needed for building and linking, without algorithms.
   Use a language- and phase-compatible skeleton mechanism; do not introduce
   forbidden exceptions, colliding sentinels, or claim placeholder values are
   correct results. Explicitly identify unimplemented bodies. Ask and report a
   blocker if no compatible mechanism exists.
4. **ES:** Conserva cualquier implementación válida existente; no la reemplaza
   por un cuerpo vacío. No escribe tests, algoritmos, README ni índices en este
   enfoque. Build solo cambia si las declaraciones nuevas necesitan conectarse.
   **EN:** Preserve valid existing implementation rather than replacing it with
   skeletons. Do not write tests, algorithms, READMEs, or indexes here. Change
   build wiring only when required for the new declarations.
5. **ES:** Comprueba compilación y enlace, o la comprobación nativa equivalente,
   y `git diff --check` del submódulo. Distingue la construcción correcta del
   rojo esperado de una suite sobre cuerpos sin implementar. No busca poner
   en verde esos tests mediante valores de relleno.
   **EN:** Check build/link or the native equivalent and submodule whitespace.
   Distinguish successful construction from expected failing assertions against
   skeletons. Do not make those tests green with placeholder values.

## Entrega / Handoff

**ES:** Devuelve una tabla breve:

| Operación del pseudocódigo | Firma idiomática | Archivo | Estado |
|---|---|---|---|
| `{operation}` | `{actual signature}` | `{actual path}` | Esqueleto o implementación conservada |

Indica adaptaciones necesarias, comprobaciones reales y bloqueos. Termina con
«Stub listo; pendiente suite/implementación» solo si las declaraciones están
completas y la construcción funciona. Si falta la suite, señala ese paso antes
de implementar; no lo omite por usar estos tres enfoques.

**EN:** Return a short mapping of pseudocode operation, actual idiomatic
signature, file, and skeleton/preserved-implementation status. Report adaptations,
real checks, and blockers. Say “Stub ready; suite/implementation pending” only
when declarations are complete and construction works. Identify a missing suite
step before implementation; these three approaches do not bypass it.
