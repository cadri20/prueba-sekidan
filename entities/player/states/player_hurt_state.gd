extends State

const HURT_DURATION: float = 0.5

var _player: Player
var _timer: float = 0.0

func enter() -> void:
	_player = host as Player
	_player.play_animation("hurt")
	_player.set_hitbox_monitoring(false)
	_player.velocity = Vector2.ZERO
	_timer = 0.0

func physics_update(delta: float) -> void:
	_timer += delta
	_player.move_and_slide()
	if _timer >= HURT_DURATION:
		if _player.is_dead():
			state_machine.transition_to("dead")
		else:
			state_machine.transition_to("idle")

func exit() -> void:
	pass
