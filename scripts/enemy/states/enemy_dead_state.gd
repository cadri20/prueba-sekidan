extends State

const DEATH_DURATION: float = 1.0

var _enemy: Enemy
var _timer: float = 0.0
var _is_dying: bool = false

func enter() -> void:
	_enemy = host as Enemy
	_enemy.velocity = Vector2.ZERO
	_timer = 0.0
	_is_dying = true

func physics_update(delta: float) -> void:
	if not _enemy:
		return
	_enemy.move_and_slide()
	if not _is_dying:
		return
	_timer += delta
	if _timer >= DEATH_DURATION:
		_is_dying = false
		_enemy.queue_free()

func exit() -> void:
	_is_dying = false
