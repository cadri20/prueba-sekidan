extends State

var _player: CharacterBody2D
var _animated_sprite: AnimatedSprite2D
var _hitbox: HitboxComponent
var _timer: float = 0.0
var _duration: float = 0.5

func enter() -> void:
	_player = get_owner() as CharacterBody2D
	_animated_sprite = _player.get_node_or_null("AnimatedSprite2D") as AnimatedSprite2D
	_hitbox = _player.get_node_or_null("HitboxComponent") as HitboxComponent
	if _animated_sprite and _animated_sprite.sprite_frames.has_animation("hurt"):
		_animated_sprite.play("hurt")
	if _hitbox:
		_hitbox.set_deferred("monitoring", false)
	_player.velocity = Vector2.ZERO
	_timer = 0.0

func physics_update(delta: float) -> void:
	_timer += delta
	_player.move_and_slide()
	if _timer >= _duration:
		if _player.health_component and _player.health_component.is_dead():
			state_machine.transition_to("dead")
		else:
			state_machine.transition_to("idle")

func exit() -> void:
	pass
