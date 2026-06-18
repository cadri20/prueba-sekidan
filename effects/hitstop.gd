extends Node
class_name Hitstop

var _hitstop_timer: float = 0.0
var _original_time_scale: float = 1.0

func _process(delta: float) -> void:
	if _hitstop_timer > 0.0:
		_hitstop_timer -= delta
		Engine.time_scale = 0.0
	else:
		Engine.time_scale = 1.0

func trigger_hitstop(duration: float = 0.06) -> void:
	_hitstop_timer = duration
