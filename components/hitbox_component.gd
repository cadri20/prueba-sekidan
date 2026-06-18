extends Area2D
class_name HitboxComponent

signal hit_landed(hurtbox: HurtboxComponent)

@export var damage: int = 10
@export var knockback_force: Vector2 = Vector2.ZERO

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	monitorable = true

func _on_area_entered(area: Area2D) -> void:
	if area is HurtboxComponent:
		if area.get_owner() == get_owner():
			return
		var hurtbox: HurtboxComponent = area as HurtboxComponent
		hit_landed.emit(hurtbox)
		hurtbox.receive_hit(damage, knockback_force, global_position)