extends PanelContainer

@onready var main: Hsilder_Container = $VBoxContainer/main
@onready var music: Hsilder_Container = $VBoxContainer/music
@onready var sfx: Hsilder_Container = $VBoxContainer/sfx

func _ready() -> void:
	main.h_slider.value_changed.connect(_on_main_value_change)
	music.h_slider.value_changed.connect(_on_music_value_change)
	sfx.h_slider.value_changed.connect(_on_sfx_value_change)


func _on_main_value_change(value:float):
	AudioServer.set_bus_volume_linear(0,value/100)
	pass
func _on_music_value_change(value:float):
	AudioServer.set_bus_volume_linear(1,value/100)
	pass
func _on_sfx_value_change(value:float):
	AudioServer.set_bus_volume_linear(2,value/100)
	pass
