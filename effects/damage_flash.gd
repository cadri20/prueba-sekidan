extends Node2D
class_name DamageFlash

@export var target: CanvasItem

var _flash_timer: float = 0.0
var _flash_duration: float = 0.15

func _ready() -> void:
	if not target:
		target = get_parent() as CanvasItem

func trigger(duration: float = 0.15) -> void:
	flash(Color(1.5, 1.5, 1.5, 1.0), duration)

func _process(delta: float) -> void:
	if _flash_timer > 0.0:
		_flash_timer -= delta
	else:
		if target:
			target.modulate = Color.WHITE

func flash(color: Color = Color.WHITE, duration: float = 0.15) -> void:
	_flash_timer = duration
	_flash_duration = duration
	if target:
		target.modulate = color
