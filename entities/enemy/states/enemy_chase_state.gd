extends State

var _enemy: Enemy

func enter() -> void:
	_enemy = host as Enemy
	if _enemy and _enemy.animated_sprite and _enemy.animated_sprite.sprite_frames.has_animation("run"):
		_enemy.animated_sprite.play("run")

func physics_update(_delta: float) -> void:
	if not _enemy:
		return
	var player_body: CharacterBody2D = _enemy.get_player()
	if not player_body:
		state_machine.transition_to("patrol")
		return
	if player_body.health_component.is_dead():
		state_machine.transition_to("patrol")
		return
	if not _enemy.is_player_in_detection_range():
		state_machine.transition_to("patrol")
		return
	var dir: Vector2 = (player_body.global_position - _enemy.global_position).normalized()
	_enemy.velocity = dir * _enemy.chase_speed
	_enemy.move_and_slide()
	_enemy.facing_direction = dir
	_enemy.update_sprite_facing()
	if player_body.global_position.distance_to(_enemy.global_position) <= _enemy.attack_range:
		state_machine.transition_to("attack")

func exit() -> void:
	pass