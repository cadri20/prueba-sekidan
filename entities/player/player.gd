extends CharacterBody2D

@export var speed: float = 150.0
@export var health: int = 100

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var health_component: HealthComponent = $HealthComponent
@onready var state_machine: StateMachine = $StateMachine
@onready var hurtbox_component: HurtboxComponent = $HurtboxComponent
@onready var hitbox_component: HitboxComponent = $HitboxComponent
@onready var hitbox_collision: CollisionShape2D = $HitboxComponent/CollisionShape2D

const HITBOX_OFFSET_X: float = 20.0

const INVINCIBILITY_DURATION: float = 0.5

var _facing_direction: Vector2 = Vector2.DOWN
var _invincible_timer: float = 0.0
var _damage_flash: Node
var _screen_shake: Node
var _hitstop: Node

func _ready() -> void:
	health_component.max_health = health
	health_component.health_changed.connect(_on_health_changed)
	health_component.health_depleted.connect(_on_health_depleted)
	hurtbox_component.damage_taken.connect(_on_damage_taken)
	hurtbox_component.owner_entity = self
	hitbox_component.hit_landed.connect(_on_hit_landed)

	_damage_flash = get_node_or_null("/root/Main/DamageFlash")
	_screen_shake = get_node_or_null("/root/Main/ScreenShake")
	_hitstop = get_node_or_null("/root/Main/Hitstop")

func _on_hit_landed(_hurtbox: HurtboxComponent) -> void:
	if _hitstop:
		_hitstop.trigger_hitstop(0.06)

func _physics_process(delta: float) -> void:
	if _invincible_timer > 0.0:
		_invincible_timer -= delta
		if animated_sprite:
			animated_sprite.visible = fmod(_invincible_timer, 0.12) > 0.06
	elif animated_sprite and not animated_sprite.visible:
		animated_sprite.visible = true

func get_input_direction() -> Vector2:
	var direction: Vector2 = Vector2.ZERO
	direction.x = Input.get_axis("move_left", "move_right")
	direction.y = Input.get_axis("move_up", "move_down")
	return direction.normalized()

func update_facing_direction() -> void:
	var input_dir: Vector2 = get_input_direction()
	if input_dir != Vector2.ZERO:
		_facing_direction = input_dir
		if input_dir.x < 0:
			animated_sprite.flip_h = true
		elif input_dir.x > 0:
			animated_sprite.flip_h = false
	update_hitbox_position()

func update_hitbox_position() -> void:
	if not hitbox_collision:
		return
	var offset_x: float = -HITBOX_OFFSET_X if animated_sprite.flip_h else HITBOX_OFFSET_X
	hitbox_collision.position.x = offset_x

func set_invincible(duration: float) -> void:
	_invincible_timer = duration
	if _invincible_timer <= 0.0 and animated_sprite:
		animated_sprite.visible = true

func get_facing_direction() -> Vector2:
	return _facing_direction

func _on_health_changed(current: int, max_h: int) -> void:
	pass

func _on_health_depleted() -> void:
	state_machine.transition_to("dead")

func _on_damage_taken(amount: int, knockback: Vector2, from_position: Vector2) -> void:
	if _invincible_timer > 0.0:
		return
	_invincible_timer = INVINCIBILITY_DURATION
	health_component.take_damage(amount)
	if _damage_flash:
		_damage_flash.trigger()
	if _screen_shake:
		_screen_shake.trigger()
	_flash_sprite()
	state_machine.transition_to("hurt")
	var knockback_dir: Vector2 = (global_position - from_position).normalized()
	velocity = knockback_dir * 200.0

func _flash_sprite() -> void:
	if not animated_sprite:
		return
	var tween: Tween = create_tween()
	animated_sprite.modulate = Color.WHITE
	tween.tween_property(animated_sprite, "modulate", Color(1.5, 1.5, 1.5, 1.0), 0.05)
	tween.tween_property(animated_sprite, "modulate", Color.WHITE, 0.1)
