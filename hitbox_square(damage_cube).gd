extends Area2D
class_name hitboxd
var damage:int = 10
var kbX_bonus = -800
var kbY_bonus = 0
var fixt_addr = false
var shake_power = 0
var cam
var hitted_targets = []
var slash_scene = preload("res://hitslash?.tscn")
var sound

signal hit_confirmed
func _ready() -> void:
	area_entered.connect(hit)
	cam = get_tree().root.find_child("camera", true, false) 
	print("CAM", cam)

func hit(area):
	var hit_position = (global_position + area.global_position) * 0.5
	if !(area is hurtbox):
		return
	
	if area is hurtbox:
		for i in 10:
			var slash = slash_scene.instantiate()
			get_tree().current_scene.add_child(slash)
			
			var angle = randf_range(0, TAU) * 1.5
			slash.global_position = hit_position + Vector2.RIGHT.rotated(angle) * randf_range(5, 20)
			slash.rotation = angle
			slash.velocity = Vector2.RIGHT.rotated(angle) * randf_range(200, 600)
		area.get_parent().flash()
		cam.apply_shake(shake_power)
		hitted_targets.append(area)
		emit_signal("hit_confirmed")
		set_deferred("monitoring", false)
		area.receive_damage(damage)
		print("HITBOX: ", fixt_addr)
		area.get_parent().apply_knockback(global_position, kbX_bonus, kbY_bonus, fixt_addr)
		area.get_parent().apply_hitstop(0.2)
		await get_tree().create_timer(0.5).timeout
		set_deferred("monitoring", true)
