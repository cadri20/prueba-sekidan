extends State

var _enemy: Enemy
var _animated_sprite: AnimatedSprite2D
var _attack_timer: float = 0.0

func enter() -> void:
	_enemy = get_owner() as Enemy
	_animated_sprite = _enemy.get_node_or_null("AnimatedSprite2D") as AnimatedSprite2D
	_attack_timer = 0.0

func physics_update(delta: float) -> void:
	if not _enemy:
		return
	var player_body: CharacterBody2D = _enemy._player as CharacterBody2D
	if not player_body:
		state_machine.transition_to("patrol")
		return
	if player_body.health_component.is_dead():
		state_machine.transition_to("patrol")
		return
	_attack_timer -= delta
	_enemy._facing_direction = (player_body.global_position - _enemy.global_position).normalized()
	_enemy.update_sprite_facing()
	_enemy.velocity = Vector2.ZERO
	_enemy.move_and_slide()
	if _attack_timer <= 0.0:
		_enemy.hitbox_component.set_deferred("monitoring", true)
		_attack_timer = _enemy.attack_cooldown
		await get_tree().create_timer(0.2).timeout
		_enemy.hitbox_component.set_deferred("monitoring", false)
	if player_body.global_position.distance_to(_enemy.global_position) > _enemy.attack_range * 1.5:
		state_machine.transition_to("chase")

func exit() -> void:
	_enemy.hitbox_component.set_deferred("monitoring", false)
