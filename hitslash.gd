extends Node2D

var velocity = Vector2.ZERO

func _ready():

	var tween = create_tween()

	tween.tween_property(
		self,
		"scale",
		Vector2.ZERO,
		0.08
	)

	tween.finished.connect(queue_free)

func _process(delta):

	position += velocity * delta
