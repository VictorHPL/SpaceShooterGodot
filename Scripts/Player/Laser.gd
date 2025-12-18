extends RayCast2D

var is_casting: bool = false setget set_is_casting

func _ready():
	set_physics_process(false)
	$Line.points[1] = Vector2.ZERO
	
func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Attack") and get_parent().can_laser:
		self.is_casting = event.is_pressed()
		
func _physics_process(delta: float) -> void:
	var cast_to_point = cast_to
	force_raycast_update()
	if is_colliding():
		get_collider().update_health(0.2)
		cast_to_point = to_local(get_collision_point())
		
	$Line.points[1] = cast_to_point
	
func set_is_casting(cast: bool) -> void:
	is_casting = cast
	if is_casting:
		show_laser()
	else:
		hide_laser()
	set_physics_process(is_casting)
	
func show_laser() -> void:
	$tween.stop_all()
	$tween.interpolate_property($Line, "width", 0, 5.0, 0.2)
	$tween.start()
	
func hide_laser() -> void:
	$tween.stop_all()
	$tween.interpolate_property($Line, "width", 5.0, 0, 0.2)
	$tween.start()
