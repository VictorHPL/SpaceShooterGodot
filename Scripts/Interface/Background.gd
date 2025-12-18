extends ParallaxBackground

export(float) var dirt_speed
export(float) var cloud_speed

onready var dirt: ParallaxLayer = get_node("Dirt")
onready var cloud: ParallaxLayer = get_node("Cloud")

func _physics_process(delta: float) -> void:
	dirt.motion_offset.y += dirt_speed * delta
	cloud.motion_offset.y += cloud_speed * delta 
