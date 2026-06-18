extends State

var _player: Player

func enter() -> void:
	_player = host as Player
	if _player and _player.animated_sprite and _player.animated_sprite.sprite_frames.has_animation("dead"):
		_player.animated_sprite.play("dead")
	_player.velocity = Vector2.ZERO
	var tween: Tween = _player.get_tree().create_tween()
	tween.tween_property(_player, "modulate:a", 0.0, 1.0).set_ease(Tween.EASE_IN)
	tween.tween_callback(_player.queue_free)

func physics_update(_delta: float) -> void:
	_player.move_and_slide()

func exit() -> void:
	pass
