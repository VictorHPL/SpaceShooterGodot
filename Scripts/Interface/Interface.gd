extends CanvasLayer

var score: int
var tempo = 0

onready var label_score: Label = get_node("ScoreContainer/Label")
onready var buttons_container: Control = get_node("ButtonsContainer")
onready var final_score: Label = get_node("RestartCanvas/Score")
onready var canvas_restart: Control = get_node("RestartCanvas")
onready var health_hud: Sprite = get_node("HealthHud")
onready var animation: AnimationPlayer = get_node("Animation")

func increase_score(value: int) -> void:
	score += value
	label_score.text = str(score)
	
func update_hud(value: int, type:String) -> void:
	match type:
		"Heal":
			health_hud.frame = value
			
		"Hurt":
			animation.play("Hit")
			health_hud.frame = value
			
			
	
func game_over() -> void:
	$RestartCanvas/Score.text = str(score)
	$ScoreContainer.hide()
	canvas_restart.show()
	$RestartCanvas/Score.show()
	$HealthHud.hide()
	$LabelTimer.hide()
	
func reset() -> void:
	$Timer.stop()
	tempo = 0
	score = 0
	health_hud.frame = 4
	label_score.text = str(score)
	final_score.hide()



func on_Timer_timeout():
	tempo += 1
	if tempo % 5 == 0:
		increase_score(1)
	$LabelTimer.text = str(tempo)
	pass # Replace with function body.


func on_show_credits():
	$Credits.show()


func on_show_options():
	$Options.show()


func _on_Back_options_pressed():
	$Options.hide()
	$ButtonsContainer.show()


func on_Back_pressed():
	$Credits.hide()
	$ButtonsContainer.show()
