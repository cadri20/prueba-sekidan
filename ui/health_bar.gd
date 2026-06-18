extends Control
class_name HealthBarUI

@onready var health_bar: ProgressBar = $HealthBar
@onready var health_label: Label = $HealthLabel

var _max_health: int = 100
var _current_health: int = 100

func _ready() -> void:
	pass

func setup(max_health_val: int, current_health_val: int) -> void:
	_max_health = max_health_val
	_current_health = current_health_val
	update_display()

func update_health(current: int, max_h: int) -> void:
	_current_health = current
	_max_health = max_h
	update_display()

func update_display() -> void:
	if health_bar:
		health_bar.max_value = _max_health
		health_bar.value = _current_health
	if health_label:
		health_label.text = "%d/%d" % [_current_health, _max_health]