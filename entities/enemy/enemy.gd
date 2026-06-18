extends CharacterBody2D
class_name Enemy

signal screen_shake_requested
signal damage_flash_requested

@export var speed: float = 80.0
@export var health: int = 60
@export var damage: int = 15
@export var detection_range: float = 250.0
@export var attack_range: float = 50.0
@export var attack_cooldown: float = 1.0
@export var chase_speed: float = 120.0
@export var patrol_speed: float = 50.0

const HITBOX_OFFSET: float = 28.0
const KNOCKBACK_FORCE: float = 200.0

@onready var health_component: HealthComponent = $HealthComponent
@onready var hurtbox_component: HurtboxComponent = $HurtboxComponent
@onready var hitbox_component: HitboxComponent = $HitboxComponent
@onready var state_machine: StateMachine = $StateMachine
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hitbox_collision: CollisionShape2D = $HitboxComponent/CollisionShape2D

var facing_direction: Vector2 = Vector2.RIGHT
var _patrol_points: Array[Vector2] = []
var _current_patrol_index: int = 0
var _player_ref: Player = null

func _ready() -> void:
	health_component.max_health = health
	health_component.current_health = health
	health_component.health_changed.connect(_on_health_changed)
	health_component.health_depleted.connect(_on_health_depleted)
	hurtbox_component.damage_taken.connect(_on_damage_taken)
	hurtbox_component.owner_entity = self
	hitbox_component.damage = damage
	add_to_group("enemy")
	_generate_patrol_points()
	if state_machine.current_state:
		state_machine.current_state.enter()

func get_player() -> Player:
	if not is_instance_valid(_player_ref):
		_player_ref = get_tree().get_first_node_in_group("player") as Player
	return _player_ref

func get_current_patrol_point() -> Vector2:
	return _patrol_points[_current_patrol_index]

func advance_patrol_point() -> void:
	_current_patrol_index = (_current_patrol_index + 1) % _patrol_points.size()

func _generate_patrol_points() -> void:
	for i in 4:
		var angle: float = TAU * float(i) / 4.0
		_patrol_points.append(global_position + Vector2.from_angle(angle) * 150.0)

func is_player_in_detection_range() -> bool:
	var player_body: Player = get_player()
	if not player_body:
		return false
	return player_body.global_position.distance_to(global_position) <= detection_range

func is_dead() -> bool:
	return health_component.is_dead()

func play_animation(anim_name: String) -> void:
	if animated_sprite and animated_sprite.sprite_frames.has_animation(anim_name):
		animated_sprite.play(anim_name)

func set_hitbox_monitoring(active: bool) -> void:
	hitbox_component.set_deferred("monitoring", active)

func is_hitbox_monitoring() -> bool:
	return hitbox_component.monitoring

func _on_health_changed(_current: int, _max_h: int) -> void:
	pass

func _on_health_depleted() -> void:
	state_machine.transition_to("dead")

func _on_damage_taken(amount: int, _knockback: Vector2, from_position: Vector2) -> void:
	if state_machine.current_state and state_machine.current_state.name == "dead":
		return
	health_component.take_damage(amount)
	screen_shake_requested.emit()
	damage_flash_requested.emit()
	_flash_sprite()
	var knockback_dir: Vector2 = (global_position - from_position).normalized()
	velocity = knockback_dir * KNOCKBACK_FORCE

func _flash_sprite() -> void:
	if not animated_sprite:
		return
	var tween: Tween = create_tween()
	animated_sprite.modulate = Color.RED
	tween.tween_property(animated_sprite, "modulate", Color.WHITE, 0.2)

func update_sprite_facing() -> void:
	if not animated_sprite:
		return
	animated_sprite.flip_h = facing_direction.x < 0

func update_hitbox_position() -> void:
	if not hitbox_collision:
		return
	var dir: Vector2 = facing_direction.normalized()
	hitbox_collision.position = dir * HITBOX_OFFSET
