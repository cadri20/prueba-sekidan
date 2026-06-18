extends State

var _player: Player

func enter() -> void:
	_player = host as Player
	if _player and _player.animated_sprite and _player.animated_sprite.sprite_frames.has_animation("idle"):
		_player.animated_sprite.play("idle")

func physics_update(_delta: float) -> void:
	if not _player:
		return
	var input_dir: Vector2 = _player.get_input_direction()
	if input_dir != Vector2.ZERO:
		state_machine.transition_to("walk")
	var attack_input: bool = Input.is_action_just_pressed("attack")
	if attack_input:
		state_machine.transition_to("attack")

func exit() -> void:
	pass
