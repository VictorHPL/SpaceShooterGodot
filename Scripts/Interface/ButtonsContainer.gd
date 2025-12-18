extends Control

signal start_game
signal show_credits
signal show_options

func on_Play_pressed() -> void:
	emit_signal("start_game")
	hide()


func on_Credits_pressed() -> void:
	emit_signal("show_credits")
	hide()


func on_Options_pressed():
	emit_signal("show_options")
	hide()
