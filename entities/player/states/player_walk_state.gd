extends State

var _player: Player
var _current_speed: float = 0.0

func enter() -> void:
	_player = host as Player
	if _player and _player.animated_sprite and _player.animated_sprite.sprite_frames.has_animation("walk"):
		_player.animated_sprite.play("walk")
	_current_speed = _player.speed

func physics_update(_delta: float) -> void:
	if not _player:
		return
	var input_dir: Vector2 = _player.get_input_direction()
	if input_dir == Vector2.ZERO:
		state_machine.transition_to("idle")
		return
	_player.velocity = input_dir * _current_speed
	_player.move_and_slide()
	_player.update_facing_direction()
	var attack_input: bool = Input.is_action_just_pressed("attack")
	if attack_input:
		state_machine.transition_to("attack")

func exit() -> void:
	pass
