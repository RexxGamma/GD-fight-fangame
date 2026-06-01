extends "res://player.gd"



func _ready() -> void:
	change_stats()

func change_stats():
	friction = 0
	air_friction = 0
	aceleration = 10000
	air_acceleration = 10000
	change_dir_accel = 10000
	Change_dir_slide = 1

var attack_dictionary = {
	2: "start_buff_cooldown",
	21: "jab",
	22: "hard_dash_attack"
}

func select_attack(id):
	if current_state == state.hitsun:
		$Sprite2D.scale = Vector2( 1, 1)
		return
	
	print("YES?", $hitboxQ.monitoring)
	can_flip = false
	if attack_dictionary.has(id):
		print("detec-ted id: ", id)
		var funcion = attack_dictionary[id]
		if has_method(funcion):
			await call(funcion)
			current_state = state.idle
		else:
			push_error("Error: " + funcion + " no existe.")
	else:
		print("ID " + str(id) + " no configurado.")

#BUGGED
func hard_dash_attack():
	attack_impulse = 720 if seeing_right else -720
	move_speed = 0
	velocity.y = 0
	attack_active = true
	use_impulse = true
	$Spike_Visual.rotation = -0.7
	$Spike_Visual.modulate.a = 0.0
	$Spike_Visual.position = Vector2( -30, -50)
	$Spike_Visual.visible = true
	$Spike_Visual.rotation_degrees = 260
	$Spike_Visual.scale = Vector2( 0.8, 0.8)
	$Sprite2D.scale = Vector2( 0.85, 0.85)
	$Sprite2D.position = Vector2( 10, -10)
	var twiin = create_tween().set_parallel(true)
	twiin.tween_property($Sprite2D,"rotation", 0.6, 0.1)
	twiin.tween_property($Sprite2D,"rotation_degrees", 200, 0.5).set_trans(Tween.TRANS_CUBIC).set_delay(0.1)
	twiin.tween_property($Sprite2D, "scale", Vector2(1, 1), 0.35)
	twiin.tween_property($Sprite2D, "position", Vector2( 0, 0), 0.45)
	
	twiin.tween_property($Spike_Visual,"rotation_degrees", 120, 0.25).set_delay(0.25)
	twiin.tween_property($Spike_Visual, "modulate:a",1.0, 0.1).set_delay(0.25)
	twiin.tween_property($Spike_Visual,"position:x", -60, 0.23).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT).set_delay(0.25)
	twiin.tween_property($Spike_Visual, "scale", Vector2(0.6, 0.6), 0.15).set_delay(0.25)
	twiin.tween_property($Spike_Visual,"position:y", 20, 0.23).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN).set_delay(0.25)
	twiin.tween_property($Spike_Visual, "modulate:a",0, 0.1).set_delay(0.43)
	await get_tree().create_timer(0.28).timeout
	activate_Circle_box(hitbox_S, true, 30.0,Vector2( -42, -5), 7, -350, 0, 5)
	await get_tree().create_timer(0.33).timeout
	activate_Circle_box(hitbox_S, false)
	attack_active = false
	use_impulse = false
	move_speed = 600

func jab(): #DAÑO: 5 + 5 + 5 = 15
	fixed_adress = true
	jab_chain = 0
	attack_active = true
	move_speed = 150
	use_impulse = true
	attack_impulse = 500 if seeing_right else -500
	#Attack 1
	$Jab_attack_default.rotation = 0
	$Jab_attack_default.modulate.a = 0.0
	$Jab_attack_default.position = Vector2(10, 20)
	$Jab_attack_default.visible = true
	var twien = create_tween().set_parallel(true)
	twien.tween_property($Jab_attack_default, "modulate:a",1.0, 0.08)
	
	twien.tween_property($Jab_attack_default,"position:x", 60, 0.15).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	twien.tween_property($Jab_attack_default, "scale", Vector2(0.7, 0.7), 0.15)
	twien.tween_property($Jab_attack_default,"position:y", -40, 0.15).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	
	twien.tween_property($Jab_attack_default,"rotation", -0.78, 0.2)
	await get_tree().create_timer(0.08).timeout
	activate_Circle_box(hitbox_S, true, 25.0,Vector2(42, -5), 5, -350, 0, 5)
	await get_tree().create_timer(0.08).timeout
	var twiens = create_tween()
	activate_Circle_box(hitbox_S, false)
	twiens.tween_property($Jab_attack_default, "modulate:a",0.0, 0.1)
	await twiens.finished
	$Jab_attack_default.visible = false
	use_impulse = false
	
	can_chain = true
	await get_tree().create_timer(0.15).timeout
	can_chain = false
	
	#Attack 2 position
	if jab_chain >= 1:
		use_impulse = true
		$Jab_attack_default.rotation = -0.7
		$Jab_attack_default.modulate.a = 0.0
		$Jab_attack_default.position = Vector2(30, -50)
		$Jab_attack_default.visible = true
		var twiin = create_tween().set_parallel(true)
		twiin.tween_property($Jab_attack_default,"rotation", 0.7, 0.3)
		twiin.tween_property($Jab_attack_default, "modulate:a",1.0, 0.1)
		twiin.tween_property($Jab_attack_default,"position:x", 60, 0.13).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
		twiin.tween_property($Jab_attack_default, "scale", Vector2(0.7, 0.7), 0.15)
		twiin.tween_property($Jab_attack_default,"position:y", 20, 0.13).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
		await get_tree().create_timer(0.1).timeout
		activate_Circle_box(hitbox_S, true, 25.0,Vector2(42, -5), 5, -500, 0, 5)
		await get_tree().create_timer(0.08).timeout
		
		var twiin_back = create_tween().set_parallel(true)
		twiin_back.tween_property($Jab_attack_default, "modulate:a",0.0, 0.1)
		activate_Circle_box(hitbox_S, false)
		use_impulse = false
		
		can_chain = true
		await get_tree().create_timer(0.2).timeout
		can_chain = false
		
		#Attack 3
		if jab_chain >= 2:
			use_impulse = true
			$Jab_attack_default.rotation = 0
			$Jab_attack_default.modulate.a = 0.0
			$Jab_attack_default.position = Vector2(10, 20)
			$Jab_attack_default.visible = true
			var twiasen = create_tween().set_parallel(true)
			twiasen.tween_property($Jab_attack_default, "modulate:a",1.0, 0.08)
			twiasen.tween_property($Jab_attack_default,"position:x", 60, 0.1).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
			twiasen.tween_property($Jab_attack_default, "scale", Vector2(0.7, 0.7), 0.15)
			twiasen.tween_property($Jab_attack_default,"position:y", -40, 0.1).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
			twiasen.tween_property($Jab_attack_default,"rotation", -0.78, 0.2)
			await get_tree().create_timer(0.08).timeout
			activate_Circle_box(hitbox_S, true, 25.0,Vector2(42, -5), 5, -350, 0, 5)
			await get_tree().create_timer(0.08).timeout
			var twisens = create_tween()
			activate_Circle_box(hitbox_S, false)
			twisens.tween_property($Jab_attack_default, "modulate:a",0.0, 0.1)
			await twisens.finished
			use_impulse = false
			$Jab_attack_default.visible = false
	
	attack_active = false
	move_speed = 600
	fixed_adress = false

func speed_buff():
	move_speed = 150
	attack_active = true
	if have_buff:
		print("lksldlkslkd")
		return
	
	await get_tree().create_timer(1).timeout
	
	attack_active = false
	move_speed = 600
	move_speed += 80
	
	$"Buff cooldown".start()
	print("LKSKLDLKSKLDSKL")
	while $"Buff cooldown".wait_time <= 0:
		have_buff = true

func start_buff_cooldown():
	if not $"Buff cooldown".timeout.is_connected(speed_buff):
		$"Buff cooldown".timeout.connect(speed_buff)
	
	$"Buff cooldown".start()
	print("LETS EXPLODE, 20 SECONDS LEFT")
	speed_buff()
