extends State

const WINDUP_RATIO: float = 0.3
const ACTIVE_RATIO: float = 0.2

enum Phase { WINDUP, ACTIVE, RECOVERY }

var _enemy: Enemy
var _animated_sprite: AnimatedSprite2D
var _timer: float = 0.0
var _phase: Phase = Phase.WINDUP
var _dealt_damage: bool = false

func enter() -> void:
	_enemy = get_owner() as Enemy
	_animated_sprite = _enemy.get_node_or_null("AnimatedSprite2D") as AnimatedSprite2D
	_timer = 0.0
	_phase = Phase.WINDUP
	_dealt_damage = false
	_play_attack_animation()
	_enemy.update_hitbox_position()
	_enemy.hitbox_component.set_deferred("monitoring", false)

func _play_attack_animation() -> void:
	if not _animated_sprite:
		return
	var anim_name: String = _get_attack_animation_name()
	if _animated_sprite.sprite_frames.has_animation(anim_name):
		_animated_sprite.play(anim_name)

func _get_attack_animation_name() -> String:
	var dir: Vector2 = _enemy._facing_direction
	if absf(dir.x) >= absf(dir.y):
		return "right_attack"
	elif dir.y > 0:
		return "down_attack"
	else:
		return "up_attack"

func physics_update(delta: float) -> void:
	if not _enemy:
		return
	var player_body: CharacterBody2D = _enemy._player as CharacterBody2D
	if not player_body or player_body.health_component.is_dead():
		state_machine.transition_to("patrol")
		return

	_enemy._facing_direction = (player_body.global_position - _enemy.global_position).normalized()
	_enemy.update_sprite_facing()
	_enemy.update_hitbox_position()
	_enemy.velocity = Vector2.ZERO
	_enemy.move_and_slide()

	_timer += delta

	var windup_time: float = _enemy.attack_cooldown * WINDUP_RATIO
	var active_end: float = windup_time + _enemy.attack_cooldown * ACTIVE_RATIO

	match _phase:
		Phase.WINDUP:
			if _timer >= windup_time:
				_phase = Phase.ACTIVE
				_enemy.hitbox_component.set_deferred("monitoring", true)
		Phase.ACTIVE:
			if not _dealt_damage and _enemy.hitbox_component.monitoring:
				_dealt_damage = _try_deal_damage()
			if _timer >= active_end:
				_phase = Phase.RECOVERY
				_enemy.hitbox_component.set_deferred("monitoring", false)
		Phase.RECOVERY:
			if _timer >= _enemy.attack_cooldown:
				if player_body.global_position.distance_to(_enemy.global_position) <= _enemy.attack_range * 1.5:
					_phase = Phase.WINDUP
					_timer = 0.0
					_dealt_damage = false
					_enemy.hitbox_component.set_deferred("monitoring", false)
					_play_attack_animation()
				else:
					state_machine.transition_to("chase")

func _try_deal_damage() -> bool:
	for area in _enemy.hitbox_component.get_overlapping_areas():
		if area is HurtboxComponent and area.owner_entity != _enemy:
			area.receive_hit(_enemy.damage, Vector2.ZERO, _enemy.global_position)
			return true
	return false

func exit() -> void:
	_enemy.hitbox_component.set_deferred("monitoring", false)