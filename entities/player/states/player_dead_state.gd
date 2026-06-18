extends State

var _player: CharacterBody2D
var _animated_sprite: AnimatedSprite2D

func enter() -> void:
	_player = get_owner() as CharacterBody2D
	_animated_sprite = _player.get_node_or_null("AnimatedSprite2D") as AnimatedSprite2D
	if _animated_sprite and _animated_sprite.sprite_frames.has_animation("dead"):
		_animated_sprite.play("dead")
	_player.velocity = Vector2.ZERO
	var tween: Tween = _player.get_tree().create_tween()
	tween.tween_property(_player, "modulate:a", 0.0, 1.0).set_ease(Tween.EASE_IN)
	tween.tween_callback(_player.queue_free)

func physics_update(_delta: float) -> void:
	_player.move_and_slide()

func exit() -> void:
	pass
