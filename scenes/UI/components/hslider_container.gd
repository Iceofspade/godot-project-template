@tool
class_name Hsilder_Container extends MarginContainer

@onready var name_text: Label = $"Hslider container/name"
@onready var h_slider: HSlider = $"Hslider container/HBoxContainer/HSlider"
@onready var value_text: Label = $"Hslider container/HBoxContainer/value"


@export var slider_name:String:
	set(value):
		slider_name = value
		if name_text :
			name_text.text = slider_name
			if slider_name == "":
				name_text.text = "place holder"

@export var min:int = 0:
	set(value):
		min = value
		if h_slider:
			h_slider.min_value = min

@export var max:int = 100:
	set(value):
		max = value
		if h_slider:
			h_slider.max_value = max
		if value_text:
			value_text.text = str(max)

@export var base:int = 1:
	set(value):
		base = value
		if h_slider:
			h_slider.value = base


func _ready() -> void:
	if name_text:
		name_text.text = slider_name
		if slider_name == "":
			name_text.text = "place holder"
	if h_slider:
		h_slider.max_value = max
		h_slider.value = base
		h_slider.min_value = min
	if value_text:
		value_text.text = str(max)
