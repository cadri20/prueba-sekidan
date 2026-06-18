# Prueba Sekidan — Top-Down 2D

Proyecto top-down 2D en Godot con un jugador controlado por FSM, enemigo con IA basada en estados y componentes reutilizables.

## Implementación

- **Jugador con FSM (5 estados):** `Idle`, `Walk`, `Attack`, `Hurt`, `Dead`. La máquina de estados es genérica —`StateMachine`/`State` se comparten entre jugador y enemigo.
- **Enemigo con IA (4 estados):** `Patrol` (waypoints circulares autogenerados), `Chase` (persigue al jugador dentro del rango de detección), `Attack` (con fases windup/active/recovery), `Dead`.
- **Componentes desacoplados:** `HealthComponent`, `HitboxComponent`, `HurtboxComponent` — funcionan de forma independiente sin asumir el tipo de su nodo padre.

## Instrucciones para abrir y probar

### Requisitos

- **Godot 4.6** 
- Sin addons externos necesarios

### Abrir el proyecto

1. Clonar el repositorio
2. Abrir Godot 4.6 → Importar → seleccionar la carpeta del proyecto
3. Ejecutar la escena principal (`F5`)

### Controles

| Acción | Tecla           |
| ------ | --------------- |
| Mover  | W A S D / ↑ ← ↓ → |
| Atacar | F               |

## Decisiones de diseño y arquitectura

### FSM genérica

`StateMachine` y `State` son clases base genéricas que no dependen de ninguna entidad. Cada estado concreto hereda de `State` y accede al host mediante la variable `host` (nodo padre de la `StateMachine`). Las transiciones se hacen por nombre: `state_machine.transition_to("walk")`, lo que permite añadir o quitar estados sin modificar la máquina.

### Componentes desacoplados

- **HealthComponent** gestiona HP, emite `health_changed` y `health_depleted`. No conoce al jugador ni al enemigo.
- **HitboxComponent** es un `Area2D` que detecta `HurtboxComponent` y llama a `receive_hit()`. Ignora hurtboxes del mismo owner.
- **HurtboxComponent** emite `damage_taken(amount, knockback, from_position)`. Cada entidad conecta esta señal a su propia lógica.

### Ataque del enemigo — fases

`EnemyAttackState` divide el ataque en tres fases con timers internos:

1. **Windup** (30% del cooldown): preparación, hitbox inactiva.
2. **Active** (20%): hitbox activa, se intenta infligir daño.
3. **Recovery** (50%): hitbox desactivada, transición a chase o nuevo ataque si el jugador sigue en rango.
