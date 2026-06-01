extends Area2D

var creador
var kb_force_x: int = -80
var kb_force_y: int = -40

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	
	$AnimatedSprite2D.frame = 0
	$AnimatedSprite2D.play("MiniExplosion")
	await $AnimatedSprite2D.animation_finished
	queue_free()

func _on_area_entered(area):
	if area is hurtbox and area.owner != creador:
		if area.get_parent().has_method("apply_knockback"):
			area.get_parent().apply_knockback(global_position, kb_force_x, kb_force_y, true)
