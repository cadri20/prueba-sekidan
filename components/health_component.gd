extends Node
class_name HealthComponent

signal health_changed(current_health: int, max_health: int)
signal health_depleted

@export var max_health: int = 100
var current_health: int = 100

var _is_dead: bool = false

func _ready() -> void:
	current_health = max_health

func take_damage(amount: int) -> void:
	if _is_dead:
		return
	current_health = maxi(0, current_health - amount)
	health_changed.emit(current_health, max_health)
	if current_health <= 0:
		_is_dead = true
		health_depleted.emit()

func heal(amount: int) -> void:
	if _is_dead:
		return
	current_health = mini(max_health, current_health + amount)
	health_changed.emit(current_health, max_health)

func is_dead() -> bool:
	return _is_dead

func reset() -> void:
	_is_dead = false
	current_health = max_health
	health_changed.emit(current_health, max_health)
