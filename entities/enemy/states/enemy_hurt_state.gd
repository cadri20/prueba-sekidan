extends State

var _enemy: Enemy
var _hurt_timer: float = 0.0
var _duration: float = 0.4

func enter() -> void:
	_enemy = get_owner() as Enemy
	_hurt_timer = _duration

func physics_update(delta: float) -> void:
	if not _enemy:
		return
	_hurt_timer -= delta
	_enemy.velocity = Vector2.ZERO
	_enemy.move_and_slide()
	if _hurt_timer <= 0.0:
		if _enemy.health_component.is_dead():
			state_machine.transition_to("dead")
		else:
			state_machine.transition_to("patrol")

func exit() -> void:
	pass
