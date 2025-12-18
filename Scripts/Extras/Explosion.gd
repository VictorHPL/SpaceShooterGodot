extends AnimatedSprite

func _ready() -> void:
	play("idle")
	
	
func on_animation_finished():
	queue_free()
