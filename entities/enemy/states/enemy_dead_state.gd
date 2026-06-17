extends State

var _enemy: Enemy

func enter() -> void:
	_enemy = get_owner() as Enemy
	_enemy.velocity = Vector2.ZERO
	await get_tree().create_timer(1.0).timeout
	_enemy.queue_free()

func physics_update(_delta: float) -> void:
	if not _enemy:
		return
	_enemy.move_and_slide()

func exit() -> void:
	pass
