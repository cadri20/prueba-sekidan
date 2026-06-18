extends State

const WAYPOINT_THRESHOLD: float = 20.0

var _enemy: Enemy

func enter() -> void:
	_enemy = host as Enemy
	if _enemy and _enemy.animated_sprite and _enemy.animated_sprite.sprite_frames.has_animation("run"):
		_enemy.animated_sprite.play("run")

func physics_update(_delta: float) -> void:
	if not _enemy:
		return
	if _enemy.is_player_in_detection_range():
		state_machine.transition_to("chase")
		return
	var target: Vector2 = _enemy.get_current_patrol_point()
	var dir: Vector2 = (target - _enemy.global_position).normalized()
	_enemy.velocity = dir * _enemy.patrol_speed
	_enemy.move_and_slide()
	if _enemy.global_position.distance_to(target) < WAYPOINT_THRESHOLD:
		_enemy.advance_patrol_point()
	if dir != Vector2.ZERO:
		_enemy.facing_direction = dir
		_enemy.update_sprite_facing()

func exit() -> void:
	pass
