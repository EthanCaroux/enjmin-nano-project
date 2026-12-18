class_name UIAnimations
extends Node

func display_number(value : int, position: Vector2, money = null):
	var number = Label.new()
	number.position = position
	number.text = str(value)
	number.z_index = 0
	number.label_settings = LabelSettings.new()
	
	var color = Color.BLACK
	if(value > 0):
		color = Color.WEB_GREEN
	if(value < 0):
		color = Color.RED
	
	number.label_settings.font_color = color
	number.label_settings.font_size = 50
	number.label_settings.outline_color = Color.WHITE
	number.label_settings.outline_size = 10
	
	if !money:
		call_deferred("add_child", number)
	else:
		#call_deferred("add_child", number)
		money.call_deferred("add_child", number)
	
	
	await number.resized
	number.pivot_offset = Vector2(number.size /2)
	
	var tween = get_tree().create_tween()
	tween.set_parallel(true)
	tween.tween_property(number, "position:y", number.position.y - 24, 0.25).set_ease(Tween.EASE_OUT)
	tween.tween_property(number, "position:y", number.position.y, 0.5).set_ease(Tween.EASE_IN).set_delay(0.25)
	tween.tween_property(number, "scale", Vector2.ZERO, 0.25).set_ease(Tween.EASE_IN).set_delay(0.5)
	
	await tween.finished
	number.queue_free()

## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#pass # Replace with function body.
#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
