extends State

const ATTACK_DURATION: float = 0.8
const HITBOX_ACTIVE_FRAME: int = 2

var _player: Player
var _hitbox: HitboxComponent
var _timer: float = 0.0

func enter() -> void:
	_player = host as Player
	_hitbox = _player.hitbox_component as HitboxComponent
	if _player and _player.animated_sprite and _player.animated_sprite.sprite_frames.has_animation("attack"):
		_player.animated_sprite.play("attack")
	if _hitbox:
		_hitbox.set_deferred("monitoring", false)
	_player.update_hitbox_position()
	_timer = 0.0
	if _player.animated_sprite:
		_player.animated_sprite.frame_changed.connect(_on_frame_changed)

func _on_frame_changed() -> void:
	if not _player.animated_sprite or not _hitbox:
		return
	if _player.animated_sprite.frame == HITBOX_ACTIVE_FRAME:
		_hitbox.set_deferred("monitoring", true)
	else:
		_hitbox.set_deferred("monitoring", false)

func physics_update(delta: float) -> void:
	if not _player:
		return
	_timer += delta

	var input_dir: Vector2 = _player.get_input_direction()
	_player.velocity = input_dir * _player.speed * 0.5
	_player.move_and_slide()
	if input_dir != Vector2.ZERO:
		_player.update_facing_direction()

	if _timer >= ATTACK_DURATION:
		if input_dir != Vector2.ZERO:
			state_machine.transition_to("walk")
		else:
			state_machine.transition_to("idle")

func exit() -> void:
	if _player and _player.animated_sprite:
		_player.animated_sprite.frame_changed.disconnect(_on_frame_changed)
	if _hitbox:
		_hitbox.set_deferred("monitoring", false)
