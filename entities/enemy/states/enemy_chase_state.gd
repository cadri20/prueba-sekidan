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
	var player_body: CharacterBody2D = _enemy._player as CharacterBody2D
	if not player_body:
		state_machine.transition_to("patrol")
		return
	if player_body.health_component.is_dead():
		state_machine.transition_to("patrol")
		return
	if not _enemy._is_player_in_detection_range():
		state_machine.transition_to("patrol")
		return
	var dir: Vector2 = (player_body.global_position - _enemy.global_position).normalized()
	_enemy.velocity = dir * 120.0
	_enemy.move_and_slide()
	_enemy._facing_direction = dir
	_enemy.update_sprite_facing()
	if player_body.global_position.distance_to(_enemy.global_position) <= _enemy.attack_range:
		state_machine.transition_to("attack")

func exit() -> void:
	pass
