extends Control


func _on_start_btm_button_up() -> void:
	get_tree().change_scene_to_file("res://scenes/game play/main.tscn")
	pass # Replace with function body.


func _on_settings_btm_button_up() -> void:
	pass # Replace with function body.


func _on_quit_btm_button_up() -> void:
	get_tree().quit()
	pass # Replace with function body.
