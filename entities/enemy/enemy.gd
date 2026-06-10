extends CharacterBody2D
class_name Enemy

enum State { PATROL, CHASE, ATTACK, HURT, DEAD }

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

var current_state: State = State.PATROL
var _player: Node = null
var _patrol_points: Array[Vector2] = []
var _current_patrol_index: int = 0
var _attack_timer: float = 0.0
var _hurt_timer: float = 0.0
var _facing_direction: Vector2 = Vector2.RIGHT
var _screen_shake: Node = null

func _ready() -> void:
	health_component.max_health = health
	health_component.health_changed.connect(_on_health_changed)
	health_component.health_depleted.connect(_on_health_depleted)
	hurtbox_component.damage_taken.connect(_on_damage_taken)
	hurtbox_component.owner_entity = self
	hitbox_component.damage = damage
	_screen_shake = get_node_or_null("/root/Main/ScreenShake")
	_generate_patrol_points()

func _physics_process(delta: float) -> void:
	_player = get_tree().get_first_node_in_group("player")
	var player_body: CharacterBody2D = _player as CharacterBody2D
	match current_state:
		State.PATROL:
			_patrol(delta)
		State.CHASE:
			_chase(delta, player_body)
		State.ATTACK:
			_attack(delta, player_body)
		State.HURT:
			_hurt(delta)
		State.DEAD:
			_dead(delta)

func _generate_patrol_points() -> void:
	for i in 4:
		var angle: float = TAU * float(i) / 4.0
		_patrol_points.append(global_position + Vector2.from_angle(angle) * 150.0)

func _patrol(delta: float) -> void:
	if _is_player_in_detection_range():
		current_state = State.CHASE
		return
	var target: Vector2 = _patrol_points[_current_patrol_index]
	var dir: Vector2 = (target - global_position).normalized()
	velocity = dir * 50.0
	move_and_slide()
	if global_position.distance_to(target) < 20.0:
		_current_patrol_index = (_current_patrol_index + 1) % _patrol_points.size()
	if dir != Vector2.ZERO:
		_facing_direction = dir

func _chase(delta: float, player_body: CharacterBody2D) -> void:
	if not player_body:
		current_state = State.PATROL
		return
	if player_body.health_component.is_dead():
		current_state = State.PATROL
		return
	if not _is_player_in_detection_range():
		current_state = State.PATROL
		return
	var dir: Vector2 = (player_body.global_position - global_position).normalized()
	velocity = dir * 120.0
	move_and_slide()
	_facing_direction = dir
	if player_body.global_position.distance_to(global_position) <= attack_range:
		current_state = State.ATTACK

func _attack(delta: float, player_body: CharacterBody2D) -> void:
	if not player_body:
		current_state = State.PATROL
		return
	if player_body.health_component.is_dead():
		current_state = State.PATROL
		return
	_attack_timer -= delta
	_facing_direction = (player_body.global_position - global_position).normalized()
	velocity = Vector2.ZERO
	move_and_slide()
	if _attack_timer <= 0.0:
		hitbox_component.monitoring = true
		_attack_timer = attack_cooldown
		await get_tree().create_timer(0.2).timeout
		hitbox_component.monitoring = false
	if player_body.global_position.distance_to(global_position) > attack_range * 1.5:
		current_state = State.CHASE

func _hurt(delta: float) -> void:
	_hurt_timer -= delta
	velocity = Vector2.ZERO
	move_and_slide()
	if _hurt_timer <= 0.0:
		if health_component.is_dead():
			current_state = State.DEAD
		else:
			current_state = State.PATROL

func _dead(delta: float) -> void:
	velocity = Vector2.ZERO
	move_and_slide()

func _is_player_in_detection_range() -> bool:
	var player_body: CharacterBody2D = _player as CharacterBody2D
	if not player_body:
		return false
	return player_body.global_position.distance_to(global_position) <= detection_range

func _on_health_changed(current: int, max_h: int) -> void:
	pass

func _on_health_depleted() -> void:
	current_state = State.DEAD
	_trigger_death_particles()

func _trigger_death_particles() -> void:
	var particles: CPUParticles2D = get_node_or_null("DeathParticles") as CPUParticles2D
	if particles:
		particles.global_position = global_position
		particles.restart()

func _on_damage_taken(amount: int, knockback: Vector2, from_position: Vector2) -> void:
	if current_state == State.DEAD:
		return
	health_component.take_damage(amount)
	if _screen_shake:
		_screen_shake.trigger()
	_flash_sprite()
	current_state = State.HURT
	_hurt_timer = 0.4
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
