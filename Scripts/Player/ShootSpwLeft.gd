extends Position2D
class_name ShootSpwLeft

const PROJECTILE = preload("res://Scenes/Player/Projectile.tscn")

export var can_triple_shot: bool = false

func _physics_process(_delta: float) -> void:
	if can_triple_shot == false:
		return
	elif can_triple_shot == true:
			shoot_spawn_left()



func shoot_spawn_left():
	if Input.is_action_just_pressed("Attack"):
		var instanced_projectile = PROJECTILE.instance()
		instanced_projectile.direction.x = -1
		instanced_projectile.global_position = global_position
		get_tree().root.call_deferred("add_child", instanced_projectile)
