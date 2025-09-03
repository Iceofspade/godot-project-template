extends Node
var camera:Camera2D

var random_strenght:float = 10.0
var shake_fade:float = 5.0
var shake_strenght:float = 0.0

var slowmo_speed = 0.1
const NORMAL_SPEED = 1
var is_slowed:= false
var slowmo_tweener:Tween 

const DAMAGE_NUMBERS = preload("res://scenes/VFXs/damage numbers.tscn")
var camera_start_pos:Vector2

func _process(delta: float) -> void:
	# Apply's camera shake
	if shake_strenght > 0:
		shake_strenght = lerpf(shake_strenght,0.0,shake_fade * delta)
		if is_instance_valid(camera):
			camera.global_position = (_random_shake_offset()+camera_start_pos) #(camera.get_viewport_rect().size/2))
	pass

## Spawns numbers at [param pos] with the value of [param damage]
func spawn_damage_numbers(pos:Vector2,damage:int):
	var dmg_num = DAMAGE_NUMBERS.instantiate()
	dmg_num.damage = damage
	dmg_num.global_position = pos
	get_tree().root.add_child(dmg_num)

## Shakes the camera [param _random_strenght] determines the intesity of the screen shake [param _shake_fade] how quik the screen shake fades
func apply_screen_shake(_random_strenght:float = random_strenght ,_shake_fade:float = shake_fade ):
	random_strenght = _random_strenght
	shake_fade = _shake_fade
	shake_strenght = random_strenght
	
func _random_shake_offset():
	return Vector2(randf_range(-shake_strenght,shake_strenght),randf_range(-shake_strenght,shake_strenght))

## Frezees the game for the duration of [param frezee_duration] 
func apply_frezee_frame(frezee_duration:float):
	Engine.time_scale = 0.05
	await get_tree().create_timer(frezee_duration*Engine.time_scale).timeout
	Engine.time_scale = 1
	pass

## Changes the slowmo state
func switch_slowmo_state():
	if !is_slowed:
		_enter_slowmo()
	else:
		_exit_slowmo()

## Starts slow motion, [br] 
## [param enter_time] The time until slowmo starts [br]
## [param exit_time] The time until slowmo ends[br]
## [param time_scale] the speed engin runs at.
func apply_slowmo(enter_time:float=0.25,exit_time:float=0.1,time_scale:float = slowmo_speed):
	_enter_slowmo(enter_time,time_scale*Engine.time_scale)
	await slowmo_tweener.finished
	_exit_slowmo(exit_time*Engine.time_scale)

func _enter_slowmo(enter_time:float=0.25,speed_overide:int = slowmo_speed):
	is_slowed = true
	if slowmo_tweener:
		slowmo_tweener.stop()
	slowmo_tweener = create_tween()
	slowmo_tweener.tween_property(Engine,"time_scale",speed_overide,enter_time)
	slowmo_tweener.play()
	#await slowmo_tweener.finished
	print("slowmo Starting")
	#Engine.time_scale = slowmo_speed

func _exit_slowmo(exit_time:float=0.1):
	is_slowed = false
	if slowmo_tweener:
		slowmo_tweener.stop()
	slowmo_tweener = create_tween()
	slowmo_tweener.tween_property(Engine,"time_scale",NORMAL_SPEED,exit_time)
	slowmo_tweener.play()
	#await slowmo_tweener.finished
	print("slowmo Stopping")
	#Engine.time_scale = NORMAL_SPEED
