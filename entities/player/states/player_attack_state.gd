extends State

var _player: CharacterBody2D
var _animated_sprite: AnimatedSprite2D
var _hitbox: HitboxComponent
var _timer: float = 0.0
var _duration: float = 0.3

func enter() -> void:
	_player = get_owner() as CharacterBody2D
	_animated_sprite = _player.get_node_or_null("AnimatedSprite2D") as AnimatedSprite2D
	_hitbox = _player.get_node_or_null("HitboxComponent") as HitboxComponent
	if _animated_sprite and _animated_sprite.sprite_frames.has_animation("attack"):
		_animated_sprite.play("attack")
	if _hitbox:
		_hitbox.monitoring = true
	_timer = 0.0

func physics_update(delta: float) -> void:
	_timer += delta
	if _timer >= _duration:
		state_machine.transition_to("idle")

func exit() -> void:
	if _hitbox:
		_hitbox.monitoring = false
