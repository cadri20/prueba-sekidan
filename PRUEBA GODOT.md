# Prueba Técnica — Programador Godot

## Ejercicio: Top-Down 2D

### Descripción general

Crear un proyecto en **Godot 4** con una escena top-down 2D que demuestre dominio del engine, buenas prácticas de programación y organización de código.

---

## Requerimientos

### Versión de Godot:

4.6.2

### Lenguaje:

GDScript

### Escena

Vista top-down 2D con un mapa navegable construido con **TileMapLayers**.

### Personaje (Player)

Implementar un `CharacterBody2D` controlado por el jugador con una **Finite State Machine** que incluya al menos los siguientes estados:

| Estado   | Descripción                     |
| -------- | ------------------------------- |
| `Idle`   | El personaje está quieto        |
| `Walk`   | El personaje se mueve con input |
| `Attack` | Ejecuta un ataque               |
| `Hurt`   | Reacción al recibir daño        |
| `Dead`   | Muerte del personaje            |

### Enemigo

Al menos un enemigo con comportamiento básico (patrullar, detectar y perseguir al jugador, atacar).

### Componentes

Implementa los siguientes nodos reutilizables:

- **HealthComponent** — Gestiona puntos de vida. Emite señales al recibir daño y al morir.
- **HitboxComponent** — Área que inflige daño a quien la toque.
- **HurtboxComponent** — Área que recibe daño de las hitboxes enemigas.

---

## Buenas prácticas

El proyecto debe estar desarrollado en **GDScript** y seguir la [guía de estilo oficial de GDScript](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_styleguide.html). Se evaluará la calidad del código, la arquitectura y la organización general del proyecto.

- **Tipado fuerte y obligatorio**: todas las variables, parámetros y valores de retorno deben declararse con su tipo explícito. No se aceptan declaraciones sin tipo.
- **Nomenclatura consistente**: seguir las convenciones oficiales — `snake_case` para variables y funciones, `PascalCase` para clases, `SCREAMING_SNAKE_CASE` para constantes y señales en pasado (`health_depleted`).
- **Componentes desacoplados**: `HealthComponent`, `HitboxComponent` y `HurtboxComponent` deben funcionar como bloques independientes, sin asumir el tipo de su nodo padre.
- **Sin magic numbers**: extraer valores relevantes como constantes con nombre descriptivo.
- **Proyecto limpio**: el proyecto debe abrirse y ejecutarse sin errores ni advertencias en la consola de Godot.
- **Estructura de carpetas coherente**: organizar los archivos por tipo o funcionalidad con nombres descriptivos que coincidan entre escena y script (`player.tscn` / `player.gd`).

## Puntos adicionales

- **LimboAI**: Usar el addon [LimboAI](https://github.com/limbonaut/limboai) para implementar el comportamiento del enemigo con un Behavior Tree / HSM.
- **Juice**: Añade retroalimentación visual o sonora que haga el juego más satisfactorio (flash al recibir daño, screen shake, partículas, sonidos, etc.).

---

## Assets

Descarga los sprites desde:
**[Tiny Swords — Pixel Frog](https://pixelfrog-assets.itch.io/tiny-swords)**

---

## Dudas o preguntas

Para cualquier consulta relacionada con el ejercicio, escribir a [david@sekidangames.com](mailto:david@sekidangames.com).

---

## Entrega

Comparte un **enlace a un repositorio público de GitHub** que incluya:

- El proyecto Godot completo y funcional.
- Un `README.md` con:
  - Descripción breve del ejercicio y lo que implementaste.
  - Instrucciones para abrir y probar el proyecto (versión de Godot, addons necesarios, controles).
  - Cualquier decisión de diseño o arquitectura relevante.

---

## Presentación técnica

Una vez realizada la entrega, el candidato deberá **exponer y justificar técnicamente** el ejercicio en una reunión posterior. Se evaluará la capacidad de explicar las decisiones de diseño y arquitectura tomadas, y responder preguntas sobre el código entregado.
