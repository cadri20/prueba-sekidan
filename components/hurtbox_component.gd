extends Area2D
class_name HurtboxComponent

signal damage_taken(amount: int, knockback: Vector2, from_position: Vector2)

@export var owner_entity: CharacterBody2D = null

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	monitoring = false
	monitorable = true

func _on_area_entered(area: Area2D) -> void:
	if area is HitboxComponent:
		pass

func receive_hit(damage: int, knockback: Vector2, from_position: Vector2) -> void:
	damage_taken.emit(damage, knockback, from_position)
