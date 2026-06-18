extends State

var _player: Player

func enter() -> void:
	_player = host as Player
	_player.play_animation("dead")
	_player.velocity = Vector2.ZERO
	var tween: Tween = _player.get_tree().create_tween()
	tween.tween_property(_player, "modulate:a", 0.0, 1.0).set_ease(Tween.EASE_IN)
	tween.tween_callback(_player.queue_free)

func physics_update(_delta: float) -> void:
	_player.move_and_slide()

func exit() -> void:
	pass
