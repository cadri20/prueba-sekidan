extends Node2D
class_name ScreenShake

@export var camera: Camera2D

var _shake_timer: float = 0.0
var _shake_duration: float = 0.25
var _intensity: float = 8.0

func _ready() -> void:
	if not camera:
		camera = get_parent() as Camera2D

func trigger(duration: float = 0.25, intensity: float = 8.0) -> void:
	_shake_timer = duration
	_shake_duration = duration
	_intensity = intensity

func _process(delta: float) -> void:
	if _shake_timer > 0.0:
		_shake_timer -= delta
		var progress: float = _shake_timer / _shake_duration
		var current_intensity: float = _intensity * progress
		if camera:
			var offset: Vector2 = Vector2(randf_range(-1, 1), randf_range(-1, 1)) * current_intensity
			camera.offset = offset
	else:
		if camera:
			camera.offset = Vector2.ZERO
