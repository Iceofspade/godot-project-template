extends Control

@onready var volume_control: PanelContainer = $"PanelContainer/VBoxContainer/ScrollContainer/VBoxContainer2/volume control"
@onready var key_bindings: PanelContainer = $"PanelContainer/VBoxContainer/ScrollContainer/VBoxContainer2/key bindings"


func save_settings():
	var file = JSON.new()
	
	pass

func load_settings():
	pass
