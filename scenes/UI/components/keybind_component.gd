@tool
extends HBoxContainer
@onready var action_name_text: Label = $name
@onready var key_bind_button_1: RemapButton = $"key bind button 1"
@onready var key_bind_button_2: RemapButton = $"key bind button 2"

@export var action_name:String = "Input Key Name":
	set(value):
		
		action_name = value
		if action_name_text:
			action_name_text.text = action_name
		if key_bind_button_1 and key_bind_button_2:
			key_bind_button_1.action = action_name
			key_bind_button_2.action = action_name
		

func _ready() -> void:
	if action_name_text:
		action_name_text.text = action_name
	if key_bind_button_1 and key_bind_button_2 and InputMap.has_action(action_name):
		key_bind_button_1.action = action_name
		key_bind_button_2.action = action_name
		key_bind_button_1.update_key_text()
		key_bind_button_2.update_key_text()
