extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var camera: Camera2D = $Camera2D
@onready var screen_shake: Node2D = $ScreenShake
@onready var damage_flash: Node2D = $DamageFlash
@onready var hitstop: Node = $Hitstop

func _ready() -> void:
	player.add_to_group("player")
	player.health_component.health_changed.connect(_on_player_health_changed)

	var health_bar: ProgressBar = $CanvasLayer/PlayerHealthBar/HealthBar
	var health_label: Label = $CanvasLayer/PlayerHealthBar/HealthLabel
	if health_bar:
		health_bar.max_value = player.health_component.max_health
		health_bar.value = player.health_component.current_health
	if health_label:
		health_label.text = "%d/%d" % [player.health_component.current_health, player.health_component.max_health]

func _on_player_health_changed(current: int, max_h: int) -> void:
	var health_bar: ProgressBar = $CanvasLayer/PlayerHealthBar/HealthBar
	var health_label: Label = $CanvasLayer/PlayerHealthBar/HealthLabel
	if health_bar:
		health_bar.max_value = max_h
		health_bar.value = current
	if health_label:
		health_label.text = "%d/%d" % [current, max_h]
