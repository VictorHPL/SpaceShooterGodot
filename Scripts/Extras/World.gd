extends Node

const PLAYER = preload("res://Scenes/Player/Player.tscn")

onready var interface: CanvasLayer = get_node("Interface")
onready var enemies_spawner: Position2D = get_node("EnemySpawner")
onready var power_up_spawner: Position2D = get_node("PowerUpSpawner")
onready var camera: Camera2D = get_node("ShakeCamera")

export(Vector2) var custom_initial_position

func start_game() -> void:
	$MenuSFX.playing = false
	$GameplaySFX.playing = true
	interface.reset()
	interface.get_node("Timer").start()
	interface.get_node("LabelTimer").visible = true
	var instanced_player =  PLAYER.instance()
	instanced_player.position = custom_initial_position
	instanced_player.connect("shake", camera, "shake")
	instanced_player.connect("game_over", interface, "game_over")
	instanced_player.connect("game_over", enemies_spawner, "game_over")
	instanced_player.connect("game_over", power_up_spawner, "game_over")
	get_tree().root.call_deferred("add_child", instanced_player)
	





func on_HSlider_value_changed(value):
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), value)
