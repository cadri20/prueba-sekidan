extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var camera: Camera2D = $Camera2D
@onready var screen_shake: Node2D = $ScreenShake
@onready var damage_flash: Node2D = $DamageFlash
@onready var hitstop: Node = $Hitstop
@onready var health_bar: ProgressBar = $CanvasLayer/PlayerHealthBar/HealthBar
@onready var health_label: Label = $CanvasLayer/PlayerHealthBar/HealthLabel

func _ready() -> void:
	player.add_to_group("player")
	player.health_component.health_changed.connect(_on_player_health_changed)
	player.screen_shake_requested.connect(_on_screen_shake_requested)
	player.damage_flash_requested.connect(_on_damage_flash_requested)
	player.hitstop_requested.connect(_on_hitstop_requested)

	_connect_enemy_signals()

	if health_bar:
		health_bar.max_value = player.health_component.max_health
		health_bar.value = player.health_component.current_health
	if health_label:
		health_label.text = "%d/%d" % [player.health_component.current_health, player.health_component.max_health]

func _connect_enemy_signals() -> void:
	for enemy_node in get_tree().get_nodes_in_group("enemy"):
		var enemy: Enemy = enemy_node as Enemy
		if enemy:
			enemy.screen_shake_requested.connect(func(): screen_shake.trigger())
			enemy.damage_flash_requested.connect(func(): damage_flash.trigger())

func _on_player_health_changed(current: int, max_h: int) -> void:
	if health_bar:
		health_bar.max_value = max_h
		health_bar.value = current
	if health_label:
		health_label.text = "%d/%d" % [current, max_h]

func _on_screen_shake_requested() -> void:
	screen_shake.trigger()

func _on_damage_flash_requested() -> void:
	damage_flash.trigger()

func _on_hitstop_requested(duration: float) -> void:
	hitstop.trigger_hitstop(duration)
