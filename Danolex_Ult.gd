extends Node2D

var player
var facing_right = true

func activate_Circle_box(class_type:GDScript, activated: bool, modif_radius = 10.0, modif_position = Vector2(0, 0), damage_val = 10, kb_x_val = 0, kb_y_val = 0, shk_pawa = 0):
	for son in get_children():
		if is_instance_of(son, class_type):
			var shape = son.get_child(0)
			if shape is CollisionShape2D:
				if activated:
					son.monitoring = true
					shape.set_deferred("disabled", true)
					shape.set_deferred("disabled", false)
					son.hitted_targets.clear()
				else:
					shape.set_deferred("disabled", true)
				shape.shape.radius = modif_radius
				shape.position = modif_position
				son.damage = damage_val
				son.kbX_bonus = kb_x_val
				son.kbY_bonus = kb_y_val
				son.shake_power = shk_pawa
				son.attacker = player
				return son


func super_attack():
	print("OWNAH = ", player)
	var pulse = create_tween()
	pulse.set_loops()
	pulse.tween_callback(func(): $Ultimate_Pulse_Visual.modulate = Color.from_hsv(0.294, 1.0, 1.0, 1.0))
	pulse.tween_interval(0.01)
	pulse.tween_callback(func(): $Ultimate_Pulse_Visual.modulate = Color.from_hsv(0.8, 1, 1))
	pulse.tween_interval(0.01)
	pulse.tween_callback(func(): $Ultimate_Pulse_Visual.modulate = Color.from_hsv(0.5, 1, 1))
	pulse.tween_interval(0.01)
	pulse.tween_callback(func(): $Ultimate_Pulse_Visual.modulate = Color.from_hsv(0.997, 1.0, 1.0, 1.0))
	pulse.tween_interval(0.01)

	if pulse:
		pulse.stop()
	print("WHERE WILL APPEAR??? ", facing_right)
	$Ultimate_Cube_Visual.scale = Vector2(0.3, 0.3)
	$Ultimate_Cube_Visual.position = Vector2(10, 0)
	$Ultimate_Pulse_Visual.position = Vector2(10, 0)
	$Ultimate_Cube_Visual.visible = true

	activate_Circle_box(hitbox_S_Ult, true, 10, Vector2(10, 0), 8, 100, 0, 14)

	var Ult = create_tween().set_parallel(true)

	Ult.tween_property($Ultimate_Cube_Visual, "modulate:a", 1.0, 0.1)
	Ult.tween_property($Ultimate_Cube_Visual, "scale", Vector2(3.5, 3.5), 0.3)
	Ult.tween_property($Ultimate_Cube_Visual, "rotation_degrees", 360, 1).set_trans(Tween.TRANS_QUAD)
	Ult.tween_property($Ultimate_Cube_Visual, "rotation_degrees", 500, 0.7).set_delay(0.8)
	Ult.tween_property($Ultimate_Cube_Visual, "rotation_degrees", 1000, 2).set_trans(Tween.TRANS_QUAD).set_delay(1.3)
	Ult.tween_property($Ultimate_Cube_Visual, "modulate:a", 0, 0.2).set_delay(1.5)
	
	if facing_right:
		Ult.tween_property($Ultimate_Cube_Visual, "position", Vector2( 300, -130), 0.455)
		Ult.tween_property($Ultimate_Pulse_Visual, "position", Vector2( 300, -130), 0.455)
		Ult.tween_property($hitboxxS_Ult, "position", Vector2(300, -130), 0.455)
	else:
		Ult.tween_property($Ultimate_Cube_Visual, "position", Vector2( -300, -130), 0.455)
		Ult.tween_property($Ultimate_Pulse_Visual, "position", Vector2( -300, -130), 0.455)
		Ult.tween_property($hitboxxS_Ult, "position", Vector2( -300, -130), 0.455)
	
	Ult.tween_property($Ultimate_Pulse_Visual, "modulate:a", 1.0, 0.1).set_delay(1.5)
	Ult.tween_property($Ultimate_Pulse_Visual, "scale", Vector2(3.5, 3.5), 0.3)
	Ult.tween_property($Ultimate_Pulse_Visual, "rotation_degrees", 360, 1).set_trans(Tween.TRANS_QUAD)
	Ult.tween_property($Ultimate_Pulse_Visual, "rotation_degrees", 500, 0.7).set_delay(0.8)
	Ult.tween_property($Ultimate_Pulse_Visual, "rotation_degrees", 1000, 2).set_trans(Tween.TRANS_QUAD).set_delay(1.3)

	await get_tree().create_timer(0.3).timeout
	activate_Circle_box(hitbox_S_Ult, true, 120, Vector2(0, 0), 3, -800, -500, 14)
	
	await get_tree().create_timer(0.05).timeout
	activate_Circle_box(hitbox_S_Ult, true, 120, Vector2(0, 0), 3, -800, -500, 14)
	
	await get_tree().create_timer(0.06).timeout
	activate_Circle_box(hitbox_S_Ult, true, 120, Vector2(0, 0), 3, -800, -500, 14)
	
	await get_tree().create_timer(0.06).timeout
	activate_Circle_box(hitbox_S_Ult, true, 120, Vector2(0, 0), 3, -800, -500, 14)
	
	await get_tree().create_timer(0.05).timeout
	activate_Circle_box(hitbox_S_Ult, true, 120, Vector2(0, 0), 3, -800, -500, 14)
	
	await get_tree().create_timer(1.09).timeout
	
	pulse.play()
	$Ultimate_Pulse_Visual.visible = true
	
	for i in 14:
	
		activate_Circle_box(hitbox_S_Ult, true, 120, Vector2(0, 0), 8, -800, -700, 14)
	
		await get_tree().create_timer(0.08).timeout
	
		activate_Circle_box(hitbox_S_Ult, false)
	
		await get_tree().create_timer(0.05).timeout
	
	if pulse:
		pulse.stop()

	var End_ult = create_tween().set_parallel(true)

	End_ult.tween_property($Ultimate_Pulse_Visual, "modulate:a", 0, 0.2)
	End_ult.tween_property($Ultimate_Pulse_Visual, "scale", Vector2(1, 1), 0.2)
	End_ult.tween_property($hitboxxS_Ult, "position", Vector2(0, 0), 0.05)

	activate_Circle_box(hitbox_S_Ult, false)
