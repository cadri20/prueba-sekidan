extends State

var _enemy: Enemy

func enter() -> void:
	_enemy = get_owner() as Enemy
	_enemy.velocity = Vector2.ZERO

func physics_update(_delta: float) -> void:
	if not _enemy:
		return
	_enemy.move_and_slide()

func exit() -> void:
	pass
