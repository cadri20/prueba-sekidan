extends Node2D

var _flash_timer: float = 0.0
var _flash_duration: float = 0.15

func trigger(duration: float = 0.15) -> void:
	_flash_timer = duration

func _process(delta: float) -> void:
	if _flash_timer > 0.0:
		_flash_timer -= delta
	else:
		modulate = Color.WHITE

func flash(color: Color = Color.WHITE, duration: float = 0.15) -> void:
	_flash_timer = duration
	_flash_duration = duration
	modulate = color