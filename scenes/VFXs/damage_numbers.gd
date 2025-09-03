extends Label

var damage:int

func _ready() -> void:
	text = str(damage)
	var tweener = create_tween()
	tweener.set_parallel(true)
	tweener.tween_property(self,"position",position+Vector2(randi_range(-100,100),randi_range(-100,100)),1)
	tweener.tween_property(self,"modulate",Color(1,1,1,0),1)
	tweener.play()
	await tweener.finished
	queue_free()
