extends Area2D

func _ready() -> void:
	area_entered.connect(Kill_everybody_in_the_world)


func Kill_everybody_in_the_world(area):
	if area is cornerbox:
		print(area)
		area.get_parent().respawn()
