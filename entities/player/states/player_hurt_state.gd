extends State

const HURT_DURATION: float = 0.5

var _player: Player
var _hitbox: HitboxComponent
var _timer: float = 0.0

func enter() -> void:
	_player = host as Player
	_hitbox = _player.hitbox_component as HitboxComponent
	if _player and _player.animated_sprite and _player.animated_sprite.sprite_frames.has_animation("hurt"):
		_player.animated_sprite.play("hurt")
	if _hitbox:
		_hitbox.set_deferred("monitoring", false)
	_player.velocity = Vector2.ZERO
	_timer = 0.0

func physics_update(delta: float) -> void:
	_timer += delta
	_player.move_and_slide()
	if _timer >= HURT_DURATION:
		if _player.health_component and _player.health_component.is_dead():
			state_machine.transition_to("dead")
		else:
			state_machine.transition_to("idle")

func exit() -> void:
	pass
