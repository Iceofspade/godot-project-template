extends Button
class_name RemapButton
@export var action : String = "ui_up"
@export var is_scondary_action:bool
var action_event:InputEvent 
# Called when the node enters the scene tree for the first time.
func _init() -> void:
	toggle_mode = true
	theme_type_variation = "RemapButton"
	
func _ready() -> void:
	set_process_unhandled_input(false)
	update_key_text()

func update_key_text():
	print(InputMap.get_actions())
	action_event = InputMap.action_get_events(action)[1 if is_scondary_action and InputMap.action_get_events(action).size() > 1 else 0]
	text = "%s" % action_event.as_text().split(" ")[0]

func _toggled(toggled_on: bool) -> void:
	set_process_unhandled_input(toggled_on)
	if button_pressed:
		text = "Press a key"
		release_focus()
	else:
		update_key_text()
		grab_focus()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_pressed():
		InputMap.action_erase_event(action,action_event)
		InputMap.action_add_event(action, event)
		button_pressed = false
