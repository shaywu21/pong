extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$VBoxContainer/Start.grab_click_focus()

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")
func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_multiplayer_toggled(toggled_on: bool) -> void:
	Settings.is_multiplayer = true
