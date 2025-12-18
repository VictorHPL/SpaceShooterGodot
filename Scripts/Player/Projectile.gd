extends Area2D
class_name Projectile

export(Vector2) var direction 
export(int) var damage
var speed = 400

func _physics_process(delta):
	translate(direction.normalized() * delta * speed)


func on_area_entered(_area) -> void:
	queue_free()


func on_screen_exited():
	queue_free()
