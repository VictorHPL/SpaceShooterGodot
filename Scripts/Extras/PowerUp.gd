extends Area2D

const EXPLOSION = preload("res://Scenes/Extras/Explosion.tscn")
const POWER_UP_SFX = preload("res://Scenes/Extras/PowerUpSFX.tscn")

export(Vector2) var velocity
export(int) var heal

var selected_type: String 
var type: Array = ["Heal", "shoot_power_up"]

func _ready():
	randomize()
	var random_number = randi() % 2
	selected_type = type[random_number]
	
func _physics_process(_delta: float) -> void:
	translate(velocity)
	
	
func on_area_entered(area) -> void:
	var instanced_sfx = POWER_UP_SFX.instance()
	get_tree().root.call_deferred("add_child", instanced_sfx)
	queue_free()

func create_explosion() -> void:
	var instanced_explosion = EXPLOSION.instance()
	instanced_explosion.global_position = global_position
	get_tree().root.call_deferred("add_child", instanced_explosion)
	queue_free()
