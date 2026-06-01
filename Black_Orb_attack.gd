extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate.a = 0.0

	# Fade in
	var fade = create_tween()
	fade.tween_property(self, "modulate:a", 1.0, 0.2)

	# Rotación continua
	var spin = create_tween()
	spin.set_loops()
	spin.tween_property(self, "rotation", rotation + TAU, 1.0)

	# Pulso en secuencia
	var pulse = create_tween()
	pulse.set_loops()

	pulse.tween_property(self, "scale", Vector2.ONE * 1.0, 0.1)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)

	pulse.tween_property(self, "scale", Vector2.ONE * 0.5, 0.2)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	pulse.tween_interval(0.1)
		
	await get_tree().create_timer(0.2).timeout
	var dissapear = create_tween()
	dissapear.tween_property(self,"modulate:a",0.0,0.4)
