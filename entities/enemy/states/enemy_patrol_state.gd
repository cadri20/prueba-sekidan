extends State

var _enemy: Enemy
var _animated_sprite: AnimatedSprite2D

func enter() -> void:
	_enemy = get_owner() as Enemy
	_animated_sprite = _enemy.get_node_or_null("AnimatedSprite2D") as AnimatedSprite2D
	if _animated_sprite and _animated_sprite.sprite_frames.has_animation("run"):
		_animated_sprite.play("run")

func physics_update(_delta: float) -> void:
	if not _enemy:
		return
	if _enemy._is_player_in_detection_range():
		state_machine.transition_to("chase")
		return
	var target: Vector2 = _enemy._patrol_points[_enemy._current_patrol_index]
	var dir: Vector2 = (target - _enemy.global_position).normalized()
	_enemy.velocity = dir * 50.0
	_enemy.move_and_slide()
	if _enemy.global_position.distance_to(target) < 20.0:
		_enemy._current_patrol_index = (_enemy._current_patrol_index + 1) % _enemy._patrol_points.size()
	if dir != Vector2.ZERO:
		_enemy._facing_direction = dir
		_enemy.update_sprite_facing()

func exit() -> void:
	pass
