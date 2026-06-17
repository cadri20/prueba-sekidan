extends CharacterBody2D
class_name Enemy

signal health_changed(current_health: int, max_health: int)
signal health_depleted

@export var speed: float = 80.0
@export var health: int = 60
@export var damage: int = 15
@export var detection_range: float = 250.0
@export var attack_range: float = 50.0
@export var attack_cooldown: float = 1.0

@onready var health_component: HealthComponent = $HealthComponent
@onready var hurtbox_component: HurtboxComponent = $HurtboxComponent
@onready var hitbox_component: HitboxComponent = $HitboxComponent
@onready var state_machine: StateMachine = $StateMachine

var _player: Node = null
var _patrol_points: Array[Vector2] = []
var _current_patrol_index: int = 0
var _facing_direction: Vector2 = Vector2.RIGHT
var _screen_shake: Node = null

func _ready() -> void:
	health_component.max_health = health
	health_component.current_health = health
	health_component.health_changed.connect(_on_health_changed)
	health_component.health_depleted.connect(_on_health_depleted)
	hurtbox_component.damage_taken.connect(_on_damage_taken)
	hurtbox_component.owner_entity = self
	hitbox_component.damage = damage
	_screen_shake = get_node_or_null("/root/Main/ScreenShake")
	_generate_patrol_points()

func _physics_process(delta: float) -> void:
	_player = get_tree().get_first_node_in_group("player")

func _generate_patrol_points() -> void:
	for i in 4:
		var angle: float = TAU * float(i) / 4.0
		_patrol_points.append(global_position + Vector2.from_angle(angle) * 150.0)

func _is_player_in_detection_range() -> bool:
	var player_body: CharacterBody2D = _player as CharacterBody2D
	if not player_body:
		return false
	return player_body.global_position.distance_to(global_position) <= detection_range

func _on_health_changed(current: int, max_h: int) -> void:
	print("Enemy health: %d/%d" % [current, max_h]);
	pass

func _on_health_depleted() -> void:
	state_machine.transition_to("dead")
	_trigger_death_particles()

func _trigger_death_particles() -> void:
	var particles: CPUParticles2D = get_node_or_null("DeathParticles") as CPUParticles2D
	if particles:
		particles.global_position = global_position
		particles.restart()

func _on_damage_taken(amount: int, knockback: Vector2, from_position: Vector2) -> void:
	if state_machine.current_state and state_machine.current_state.name == "dead":
		return
	health_component.take_damage(amount)
	if _screen_shake:
		_screen_shake.trigger()
	_flash_sprite()
	state_machine.transition_to("hurt")
	var knockback_dir: Vector2 = (global_position - from_position).normalized()
	velocity = knockback_dir * 200.0

func _flash_sprite() -> void:
	var sprite: ColorRect = get_node_or_null("Sprite") as ColorRect
	if sprite:
		var tween: Tween = create_tween()
		sprite.modulate = Color.WHITE
		tween.tween_property(sprite, "modulate", Color(1.5, 1.5, 1.5, 1.0), 0.05)
		tween.tween_property(sprite, "modulate", Color.WHITE, 0.1)

func get_facing_direction() -> Vector2:
	return _facing_direction
