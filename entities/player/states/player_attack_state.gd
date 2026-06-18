extends State

const ATTACK_DURATION: float = 0.8
const HITBOX_ACTIVE_FRAME: int = 2

var _player: Player
var _timer: float = 0.0

func enter() -> void:
	_player = host as Player
	_player.play_animation("attack")
	_player.set_hitbox_monitoring(false)
	_player.update_hitbox_position()
	_timer = 0.0
	_player.connect_frame_changed(_on_frame_changed)

func _on_frame_changed() -> void:
	if _player.get_animation_frame() == HITBOX_ACTIVE_FRAME:
		_player.set_hitbox_monitoring(true)
	else:
		_player.set_hitbox_monitoring(false)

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
	_player.disconnect_frame_changed(_on_frame_changed)
	_player.set_hitbox_monitoring(false)
