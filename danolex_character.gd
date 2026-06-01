extends "res://player.gd"

var ulti_scene = preload("res://Supers/Danolex_Ult.tscn")

var attack_dictionary = {
	1: "lazzy_idle",
	2: "idle_hard",
	7 : "super_attack",
	11: "diagonal_up",
	12: "Diagonal_up_hard",
	21: "jab",
	22: "lateral_hard",
	27 : "super_attack",
	31: "diagonal_up",
	32: "Diagonal_up_hard",
	41: "diagonal_down",
	42: "down_hard",
	61: "diagonal_down",
	62: "down_hard",
	101: "idle_air_lazy",
	102: "idle_hard_air",
	111: "air_up_lazzy",
	112: "diagonal_up_air_hard",
	121: "air_jab",
	122: "lateral_hard",
	131: "air_up_lazzy",
	132: "diagonal_up_air_hard",
	141: "air_down",
	142: "diagonal_air_down",
	161: "air_down",
	162: "diagonal_air_down"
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
		

func idle_air_lazy(): #DAÑO: 16
	fixed_adress = true
	attack_active = true
	self.activate_Square_box(hitbox, true, Vector2( 5, 2.5), Vector2(0, 0), 16, -300, -300, 4)
	gravity = 1000
	move_speed = 0
	$Sprite2D.rotation_degrees = 0
	
	var twewn = create_tween()
	twewn.tween_property($Sprite2D, "scale", Vector2(2, 0.6), 0.1).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	while twewn.is_running():
		
		velocity = Vector2.ZERO
		
		await get_tree().process_frame
	
	await get_tree().create_timer(0.01).timeout
	
	
	var tween_back = create_tween()
	tween_back.tween_property($Sprite2D, "scale", Vector2(1, 1), 0.1).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	await get_tree().create_timer(0.07).timeout
	gravity = 5100
	move_speed = 600
	self.activate_Square_box(hitbox, false)
	attack_active = false
	fixed_adress = false

func lazzy_idle(): #DAÑO: 22
	attack_active = true
	move_speed = 0
	$Colortrigger_visual.position = Vector2(10, 20) 
	
	var t = create_tween().set_parallel(true)
	t.tween_property($Colortrigger_visual, "modulate:a",1.0, 0.1)
	$Colortrigger_visual.visible = true
	t.tween_property($Colortrigger_visual, "position:x", 60, 0.3).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	t.tween_property($Colortrigger_visual, "position:y", -60, 0.3).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	t.tween_property($Colortrigger_visual, "scale", Vector2(0.8, 0.8), 0.15)
	t.tween_property($Colortrigger_visual, "modulate:a",0.0, 0.1).set_delay(0.25)
	
	await get_tree().create_timer(0.06).timeout
	activate_Circle_box(hitbox_S, true, 40.0,Vector2(35, -15), 22, -1000, 700, 6)
	
	await get_tree().create_timer(0.2).timeout
	$Colortrigger_visual.visible = false
	activate_Circle_box(hitbox_S,false)
	move_speed = 600
	jump_speed = 1100
	attack_active = false
	can_flip = true

func lateral_hard(): #DAÑO: 28
	attack_impulse = 720 if seeing_right else -720
	fixed_adress = true
	velocity.y = 0
	move_speed = 0
	attack_active = true
	$Sprite2D.rotation_degrees = 0
	print("PLAYER: ", fixed_adress)
	if is_on_floor():
		var t = create_tween().set_parallel(true)
		velocity.y = -700
		
		t.tween_property($Sprite2D, "rotation_degrees", 45, 0.07).set_trans(Tween.TRANS_SINE)
		t.tween_property($Sprite2D, "scale", Vector2(0.9, 0.9), 0.1)
		t.tween_property($Sprite2D, "rotation_degrees", 30, 0.15).set_trans(Tween.TRANS_SINE).set_delay(0.1)
		await get_tree().create_timer(0.15).timeout
		gravity = 1
		use_impulse = true
		await get_tree().create_timer(0.1).timeout
		var tt = create_tween().set_parallel(true)
		tt.tween_property($Sprite2D, "rotation_degrees", -90, 0.23).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
		tt.tween_property($Sprite2D, "scale", Vector2(0.9, 1.7), 0.14).set_delay(0.15)
		velocity.x = 1000 if seeing_right else -1000
		
		await get_tree().create_timer(0.16).timeout
		
		activate_Square_box(hitbox, true, Vector2(4, 3.5), Vector2(10, 0), 28, 170, -200, 10)
		await tt.finished
		await get_tree().create_timer(0.05).timeout
		use_impulse = false
		await get_tree().create_timer(0.05).timeout
		var ttt = create_tween().set_parallel(true)
		ttt.tween_property($Sprite2D, "rotation_degrees", 0, 0.1).set_trans(Tween.TRANS_SINE)
		ttt.tween_property($Sprite2D, "scale", Vector2(1, 1), 0.2).set_trans(Tween.TRANS_SINE)
	else:
		var tttt = create_tween().set_parallel(true)
		tttt.tween_property($Sprite2D, "rotation_degrees", -90, 0.16).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
		tttt.tween_property($Sprite2D, "scale", Vector2(0.9, 1.7), 0.14)
		await get_tree().create_timer(0.04).timeout
		gravity = 200
		use_impulse = true
		await get_tree().create_timer(0.06).timeout
		activate_Square_box(hitbox, true, Vector2(4, 3), Vector2(15, 0), 28, 170, -200, 10)
		await get_tree().create_timer(0.27).timeout
		use_impulse = false
		await get_tree().create_timer(0.03).timeout
	
	activate_Square_box(hitbox, false)
	fixed_adress = false
	gravity = 5100
	move_speed = 600
	attack_active = false
	pass

func diagonal_air_down(): #DAÑO: 26
	attack_impulse = 200 if seeing_right else -200
	attack_active = true
	use_impulse = true
	$Sprite2D.rotation_degrees = 0
	$Sprite2D.scale = Vector2( 1, 1)
	$Pulsetrigger_Visual.rotation = 1.0
	$Pulsetrigger_Visual.modulate.a = 0.0
	$Pulsetrigger_Visual.position = Vector2(36, -5)
	$Pulsetrigger_Visual.visible = true
	
	$Pulse_Trigger_Visual_2.rotation = 1.0
	$Pulse_Trigger_Visual_2.modulate.a = 0.0
	$Pulse_Trigger_Visual_2.position = Vector2(36, -5)
	$Pulse_Trigger_Visual_2.visible = true
	velocity.y = -1100
	
	#RIGHT PULSE TRIGGER
	var twsen = create_tween().set_parallel(true)
	twsen.tween_property($Pulsetrigger_Visual, "modulate:a",1.0, 0.2)
	twsen.tween_property($Pulsetrigger_Visual,"position:x", 26, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	twsen.tween_property($Pulsetrigger_Visual, "scale", Vector2(0.7, 0.7), 0.15)
	twsen.tween_property($Pulsetrigger_Visual,"position:y", 80, 0.25).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	#LEFT PULSE TRIGGER
	var twc = create_tween().set_parallel(true)
	twc.tween_property($Pulse_Trigger_Visual_2, "modulate:a",1.0, 0.2)
	twc.tween_property($Pulse_Trigger_Visual_2,"position:x", -26, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	twc.tween_property($Pulse_Trigger_Visual_2, "scale", Vector2(0.7, 0.7), 0.15)
	twc.tween_property($Pulse_Trigger_Visual_2,"position:y", 80, 0.25).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	
	await get_tree().create_timer(0.08).timeout
	activate_Square_box(hitbox, false)
	activate_Circle_box(hitbox_S, true, 45, Vector2( 0, 40), 26, -600, -2000, 8)
	#RIGHT PULSE TRIGGER
	var twen = create_tween().set_parallel(true)
	twen.tween_property($Pulsetrigger_Visual,"position:x", -10, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	twen.tween_property($Pulsetrigger_Visual, "modulate:a",0.0, 0.1).set_delay(0.13)
	#LEFT PULSE TRIGGER
	var tw = create_tween().set_parallel(true)
	tw.tween_property($Pulse_Trigger_Visual_2,"position:x", 10, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	tw.tween_property($Pulse_Trigger_Visual_2, "modulate:a",0.0, 0.1).set_delay(0.13)
	
	await get_tree().create_timer(0.18).timeout
	use_impulse = false
	activate_Circle_box(hitbox_S, false)
	attack_active = false
	move_speed = 600
	$Pulsetrigger_Visual.visible = false
	$Pulse_Trigger_Visual_2.visible = false
	using_air_jumpattack = false

func diagonal_up_air_hard(): #DAÑO: 24
	print(countable_air_attacks)
	attack_active = true
	move_speed = 1
	attack_impulse = 750 if facing_right else -750
	$Ufo_Visual.visible = true
	use_impulse = true
	
	if countable_air_attacks < max_jump_attacks and using_air_jumpattack == false:
		using_air_jumpattack = true
		countable_air_attacks += 1
		velocity.y = -1000
		var twfen = create_tween().set_parallel(true)
		twfen.tween_property($Sprite2D, "modulate:a", 0.0, 0.03)
		twfen.tween_property($Ufo_Visual, "modulate:a", 1.0, 0.05)
	var ttf = create_tween()
	
	ttf.tween_property($Ufo_Visual, "rotation", 0.4, 0.2)
	activate_Circle_box(hitbox_S, true, 23.0,Vector2(0, 0), 24, 20, 0, 10)
	
	await get_tree().create_timer(0.1).timeout
	
	var twx = create_tween()
	twx.tween_property($Ufo_Visual, "rotation", 0.00001, 0.2)
	gravity = 3500
	move_speed = 600
	await get_tree().create_timer(0.3).timeout
	use_impulse = false
	gravity = 5100
	var tc = create_tween()
	tc.tween_property($Sprite2D,"modulate:a",1.0, 0.1)
	tc.tween_property($Ufo_Visual, "modulate:a", 0.0, 0.1)
	activate_Circle_box(hitbox_S, false)
	$Ufo_Visual.visible = false
	attack_active = false
	using_air_jumpattack = false

func air_up_lazzy(): #DAÑO: 19
	attack_active = true
	move_speed = 150
	velocity.y = -1100
	$Pulsetrigger_Visual.rotation = 0.0
	$Pulsetrigger_Visual.modulate.a = 0.0
	$Pulsetrigger_Visual.position = Vector2(30, -15)
	$Pulsetrigger_Visual.visible = true
	var twiin = create_tween().set_parallel(true)
	twiin.tween_property($Pulsetrigger_Visual,"rotation", -1.8, 0.38)
	twiin.tween_property($Pulsetrigger_Visual, "modulate:a",1.0, 0.1)
	twiin.tween_property($Pulsetrigger_Visual,"position:x", 40, 0.23).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	twiin.tween_property($Pulsetrigger_Visual, "scale", Vector2(0.8, 0.8), 0.15)
	twiin.tween_property($Pulsetrigger_Visual,"position:y", -70, 0.23).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	twiin.tween_property($Pulsetrigger_Visual,"position:x", -15, 0.23).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT).set_delay(0.15)
	await get_tree().create_timer(0.07).timeout
	activate_Circle_box(hitbox_S, true, 40.0,Vector2( 10, -20), 19, -400, -100, 5)
	await get_tree().create_timer(0.065).timeout
	
	var twiin_back = create_tween().set_parallel(true)
	twiin_back.tween_property($Pulsetrigger_Visual, "modulate:a",0.0, 0.1)
	activate_Square_box(hitbox, false)
	attack_active = false
	using_air_jumpattack = false
	move_speed = 600
	can_flip = true

func Diagonal_up_hard(): #DAÑO: 27
	attack_active = true
	move_speed = 250
	velocity.y = -1300
	$Pulse_Trigger_Visual_2.rotation = 1.0
	$Pulse_Trigger_Visual_2.modulate.a = 0.0
	$Pulse_Trigger_Visual_2.position = Vector2(36, -5)
	$Pulse_Trigger_Visual_2.visible = true
	
	activate_Circle_box(hitbox_S, true, 26, Vector2( 30, 0), 5, -900, 800, 8)
	var t = create_tween().set_parallel(true)
	t.tween_property($Pulse_Trigger_Visual_2, "modulate:a",1.0, 0.1)
	t.tween_property($Pulse_Trigger_Visual_2,"position:x", 130, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	t.tween_property($Pulse_Trigger_Visual_2, "scale", Vector2(0.9, 0.9), 0.15)
	t.tween_property($Pulse_Trigger_Visual_2,"position:y", -60, 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	
	
	var twen = create_tween().set_parallel(true)
	twen.tween_property($Pulse_Trigger_Visual_2,"position:x", 12, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	twen.tween_property($Pulse_Trigger_Visual_2, "modulate:a",0.0, 0.1).set_delay(0.13)
	await get_tree().create_timer(0.07).timeout
	activate_Square_box(hitbox, true, Vector2( 2.5, 2.5), Vector2( 8, 0), 4, -800, 800, 0)
	activate_Circle_box(hitbox_S, true, 38, Vector2( 10, -20), 8, -800, 100, 8)
	await get_tree().create_timer(0.1).timeout
	activate_Circle_box(hitbox_S, false)
	await get_tree().create_timer(0.09).timeout
	activate_Circle_box(hitbox_S, true, 38, Vector2( 10, -20), 10, -800, 100, 8)
	await get_tree().create_timer(0.07).timeout
	activate_Circle_box(hitbox_S, false)
	activate_Square_box(hitbox, false)
	print(velocity)
	attack_active = false
	move_speed = 600

func idle_hard_air(): #DAÑO: 8 + 8 + 9 = 25
	fixed_adress = true
	attack_active = true
	move_speed = 200
	gravity = 400
	velocity.y = 0
	$Pulse_Trigger_Visual_2.rotation = 1.0
	$Pulse_Trigger_Visual_2.modulate.a = 0.0
	$Pulse_Trigger_Visual_2.position = Vector2(10, 0)
	$Pulse_Trigger_Visual_2.visible = true
	$Pulse_Trigger_Visual_2.scale = Vector2( 0.4, 0.4)
	
	
	var t = create_tween().set_parallel(true)
	t.tween_property($Pulse_Trigger_Visual_2, "modulate:a",1.0, 0.1)
	t.tween_property($Pulse_Trigger_Visual_2,"position:x", 50, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	
	activate_Square_box(hitbox, true, Vector2( 3, 4), Vector2( 20, 0), 8, -1200, -600, 8)
	await t.finished
	var tt = create_tween().set_parallel(true)
	tt.tween_property($Pulse_Trigger_Visual_2, "scale", Vector2(0.9, 0.9), 0.15)
	tt.tween_property($Pulse_Trigger_Visual_2,"position:y", 30, 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	tt.tween_property($Pulse_Trigger_Visual_2,"position:x", -50, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	tt.tween_property($Pulse_Trigger_Visual_2,"position:y", 0, 0.15).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN).set_delay(0.1)
	tt.tween_property($Pulse_Trigger_Visual_2, "scale", Vector2(0.2, 0.2), 0.15).set_delay(0.15)
	activate_Square_box(hitbox, false)
	await get_tree().create_timer(0.1).timeout
	activate_Square_box(hitbox, true, Vector2( 3, 4), Vector2( 0, 0), 8, -1400, -600, 8)
	await get_tree().create_timer(0.05).timeout
	activate_Square_box(hitbox, false)
	await get_tree().create_timer(0.1).timeout
	activate_Square_box(hitbox, true, Vector2( 3.5, 4), Vector2( -10, 0), 9, -1400, 5, 8)
	
	var twen = create_tween().set_parallel(true)
	twen.tween_property($Pulse_Trigger_Visual_2,"position:x", -10, 0.15).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	twen.tween_property($Pulse_Trigger_Visual_2, "modulate:a",0.0, 0.1)
	
	await get_tree().create_timer(0.1).timeout
	activate_Square_box(hitbox, false)
	print(velocity)
	attack_active = false
	move_speed = 600
	gravity = 5100

func jab(): #DAÑO: 7 + 7 + 7 = 21 TOTAL: 27
	fixed_adress = true
	jab_chain = 0
	attack_active = true
	move_speed = 150
	attack_impulse = 500 if seeing_right else -500
	#Attack 1
	$Jab_attack_default.rotation = 0
	$Jab_attack_default.modulate.a = 0.0
	$Jab_attack_default.position = Vector2(10, 20)
	$Jab_attack_default.visible = true
	var twien = create_tween().set_parallel(true)
	twien.tween_property($Jab_attack_default, "modulate:a",1.0, 0.08)
	
	twien.tween_property($Jab_attack_default,"position:x", 60, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	twien.tween_property($Jab_attack_default, "scale", Vector2(0.7, 0.7), 0.15)
	twien.tween_property($Jab_attack_default,"position:y", -40, 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	
	twien.tween_property($Jab_attack_default,"rotation", -0.78, 0.3)
	await get_tree().create_timer(0.08).timeout
	activate_Circle_box(hitbox_S, true, 25.0,Vector2(42, -5), 7, -350, 0, 5)
	await get_tree().create_timer(0.11).timeout
	var twiens = create_tween()
	activate_Circle_box(hitbox_S, false)
	twiens.tween_property($Jab_attack_default, "modulate:a",0.0, 0.1)
	await twiens.finished
	$Jab_attack_default.visible = false
	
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
		twiin.tween_property($Jab_attack_default,"rotation", 0.7, 0.38)
		twiin.tween_property($Jab_attack_default, "modulate:a",1.0, 0.1)
		twiin.tween_property($Jab_attack_default,"position:x", 60, 0.23).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
		twiin.tween_property($Jab_attack_default, "scale", Vector2(0.7, 0.7), 0.15)
		twiin.tween_property($Jab_attack_default,"position:y", 20, 0.23).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
		await get_tree().create_timer(0.1).timeout
		activate_Circle_box(hitbox_S, true, 25.0,Vector2(42, -5), 7, -350, 0, 5)
		await get_tree().create_timer(0.15).timeout
		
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
			$Default_attack.position = Vector2(10, 9) 
			$Default_attack.rotation = 0
			var t = create_tween().set_parallel(true)
			t.tween_property($Default_attack, "scale", Vector2(0.8, 0.8), 0.0)
			t.tween_property($Default_attack, "modulate:a",1.0, 0.1)
			$Default_attack.visible = true
			t.tween_property($Default_attack, "position", Vector2(80, -9), 0.28).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
			
			await  get_tree().create_timer(0.1).timeout
			activate_Circle_box(hitbox_S, true, 18.0,Vector2(80, -9), 7, -250, 0, 5)
			await  get_tree().create_timer(0.05).timeout
			use_impulse = false
			await  get_tree().create_timer(0.19).timeout
			
			var tw = create_tween().set_parallel(true)
			tw.tween_property($Default_attack, "position", Vector2(-8, -9), 0.24).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
			tw.tween_property($Default_attack, "scale", Vector2(0.2, 0.2), 0.15)
			tw.tween_property($Default_attack, "modulate:a",0.0, 0.0).set_delay(0.05)
			var ts = create_tween()
			ts.tween_property($Default_attack, "modulate:v", 1.0, 0.0)
			$Default_attack.visible = false
			activate_Circle_box(hitbox_S,false)
	
	attack_active = false
	move_speed = 600
	fixed_adress = false

func diagonal_down(): #DAÑO: 12
	attack_impulse = 600 if seeing_right else -600
	attack_active = true
	$Default_attack_2.rotation = 0.0
	$Default_attack_2.visible = true
	$Default_attack_2.scale = Vector2(0.6, 0.6)
	$Default_attack_2.position = Vector2(5, 10)
	$Sprite2D.rotation = -13.3
	move_speed = 0
	use_impulse = true
	
	var t = create_tween().set_parallel(true)
	t.tween_property($Default_attack_2, "modulate:a", 1.0, 0.15)
	t.tween_property($Default_attack_2, "position", Vector2( 30, 15), 0.12)
	await get_tree().create_timer(0.1).timeout
	activate_Square_box(hitbox, true, Vector2(2.5, 2.3), Vector2(25, 10), 12, 30, -200, 4)
	await get_tree().create_timer(0.18).timeout
	var tt = create_tween().set_parallel(true)
	tt.tween_property($Default_attack_2, "position", Vector2( -10, -15), 0.12)
	tt.tween_property($Default_attack_2, "modulate:a", 0.0, 0.1)
	await get_tree().create_timer(0.05).timeout
	use_impulse = false
	activate_Square_box(hitbox, false)
	attack_active = false
	move_speed = 600

func air_jab(): #DAÑO: 14
	attack_impulse = 800 if seeing_right else -800
	air_repeat += 1
	if air_repeat >= 2:
		gravity =  5100
		attack_active = false
		move_speed = 600
		return
	
	move_speed = 100
	gravity =  1000
	attack_active = true
	move_speed = 170
	velocity.y = 0
	#Attack 1
	$Colortrigger_visual.position = Vector2(10, 9) 
	use_impulse = true
	var t = create_tween().set_parallel(true)
	t.tween_property($Colortrigger_visual, "scale", Vector2(0.9, 0.9), 0.0)
	t.tween_property($Colortrigger_visual, "modulate:a",1.0, 0.1)
	$Colortrigger_visual.visible = true
	t.tween_property($Colortrigger_visual, "position:x", 80, 0.13).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	await  get_tree().create_timer(0.1).timeout
	activate_Circle_box(hitbox_S, true, 40.0,Vector2(64, 10), 14, -100, -200, 5)
	await  get_tree().create_timer(0.08).timeout
	
	var tw = create_tween().set_parallel(true)
	tw.tween_property($Colortrigger_visual, "position:x", -8, 0.1).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tw.tween_property($Colortrigger_visual, "scale", Vector2(0.2, 0.15), 0.1)
	tw.tween_property($Colortrigger_visual, "modulate:v", 0.1, 0.0)
	tw.tween_property($Colortrigger_visual, "modulate:a",0.0, 0.0).set_delay(0.02)
	await  get_tree().create_timer(0.03).timeout
	use_impulse =  false
	var ts = create_tween()
	ts.tween_property($Colortrigger_visual, "modulate:v", 1.0, 0.0)
	$Colortrigger_visual.visible = false
	activate_Square_box(hitbox, false)
	activate_Circle_box(hitbox_S,false)
	gravity =  5100
	attack_active = false
	move_speed = 500

func air_down(): #DAÑO: 15
	attack_impulse = 400 if seeing_right else -400
	attack_active = true
	move_speed = 0
	velocity.y = -1100
	use_impulse = true
	activate_Circle_box(hitbox_S, true, 30.0,Vector2(32, 30), 15, 40, -700, 5)
	$Jab_attack_default.rotation = 0.0
	$Jab_attack_default.modulate.a = 0.0
	$Jab_attack_default.position = Vector2(30, 30)
	$Jab_attack_default.visible = true
	var twiin = create_tween().set_parallel(true)
	twiin.tween_property($Jab_attack_default,"rotation", 1.8, 0.38)
	twiin.tween_property($Jab_attack_default, "modulate:a",1.0, 0.1)
	twiin.tween_property($Jab_attack_default,"position:x", 45, 0.23).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	twiin.tween_property($Jab_attack_default, "scale", Vector2(0.7, 0.7), 0.15)
	twiin.tween_property($Jab_attack_default,"position:y", 50, 0.23).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	twiin.tween_property($Jab_attack_default,"position:x", 15, 0.23).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT).set_delay(0.15)
	await get_tree().create_timer(0.156).timeout
	
	var twiin_back = create_tween().set_parallel(true)
	use_impulse = false
	twiin_back.tween_property($Jab_attack_default, "modulate:a",0.0, 0.1)
	activate_Circle_box(hitbox_S, false)
	activate_Square_box(hitbox, false)
	attack_active = false
	using_air_jumpattack = false
	move_speed = 600
	can_flip = true

func diagonal_up(): #DAÑO: 16 TOTAL: 21
	attack_impulse = 600 if seeing_right else -600
	fixed_adress = true
	attack_active = true
	$Sprite2D.rotation = 6.56241893768311
	$Default_attack_2.visible = true
	$Default_attack_2.position = Vector2(0, 0)
	$Default_attack_2.rotation = 0
	$Default_attack_2.scale = Vector2(0.6, 0.6)
	move_speed = 100
	gravity = 50
	velocity.y = 0
	use_impulse = true
	activate_Square_box(hitbox, true, Vector2(1.3, 2), Vector2(5, 0), 5, -100, -300, 3)
	var t = create_tween().set_parallel(true)
	t.tween_property($Default_attack_2, "modulate:a", 1.0, 0.1)
	t.tween_property($Default_attack_2, "rotation", -1, 0.1)
	t.tween_property($Default_attack_2, "position", Vector2( 40, -40), 0.2)
	await get_tree().create_timer(0.15).timeout
	activate_Circle_box(hitbox_S, true, 30, Vector2(30, -20), 16, -250, 400, 5)
	if seeing_right:
		velocity.x = 400
	else:
		velocity.x = -400
	
	await get_tree().create_timer(0.1).timeout
	use_impulse = false
	var tt = create_tween()
	activate_Square_box(hitbox, false)
	activate_Circle_box(hitbox_S, false)
	tt.tween_property($Default_attack_2, "modulate:a", 0.0, 0.1)
	$Default_attack_2.visible = false
	move_speed = 600
	gravity = 5100
	fixed_adress = false
	attack_active = false
	can_flip = true

func down_hard(): #DAÑO: 25
	attack_active = true
	move_speed = 170
	
	$Pulsetrigger_Visual.position = Vector2(5, 0)
	$Pulsetrigger_Visual.visible = true
	var t = create_tween().set_parallel(true)
	t.tween_property($Pulsetrigger_Visual, "modulate:a", 1.0, 0.1)
	t.tween_property($Pulsetrigger_Visual, "position", Vector2(60, -25), 0.17).set_trans(Tween.TRANS_QUAD)
	t.tween_property($Pulsetrigger_Visual, "scale" , Vector2( 0.7, 0.7), 0.14).set_trans(Tween.TRANS_QUAD)
	await get_tree().create_timer(0.125).timeout
	
	var hsdf = activate_Circle_box(hitbox_S, true, 20, Vector2(60, -25), 11, -600, -500, 8)
	
	var hitted = func():
		var tt = create_tween()
		tt.tween_property($Pulsetrigger_Visual, "position", Vector2(70, 16), 0.08).set_trans(Tween.TRANS_QUAD)
		if hit_connected:
			
			return
		await get_tree().create_timer(0.1).timeout
		activate_Circle_box(hitbox_S, false)
		await get_tree().create_timer(0.04).timeout
		hit_connected = true
		activate_Circle_box(hitbox_S, true, 20, Vector2(70, 17), 14, -100, 60, 8)
	
	hsdf.hit_confirmed.connect(hitted, CONNECT_ONE_SHOT)
	await get_tree().create_timer(0.5).timeout
	activate_Circle_box(hitbox_S, false)
	var tw = create_tween().set_parallel(true)
	tw.tween_property($Pulsetrigger_Visual, "position", Vector2(10, 0), 0.1)
	tw.tween_property($Pulsetrigger_Visual, "modulate:a", 0, 0.1)
	attack_active = false
	hit_connected = false
	move_speed = 600
	await tw.finished
	$Pulsetrigger_Visual.visible = true

func idle_hard(): #DAÑO: 24
	attack_id = 1
	var _hitbox_managment = func():
		
		activate_Square_box(hitbox, false)
		await get_tree().create_timer(0.03).timeout
		for i in 3:
			activate_Square_box(hitbox, true,Vector2(5, 1), Vector2(40, 5), 6, -800, -800, 8)
			await get_tree().create_timer(0.1).timeout
			activate_Square_box(hitbox, false)
			await get_tree().create_timer(0.1).timeout
		
		activate_Square_box(hitbox, true,Vector2(5, 1), Vector2(40, 5), 6, -150, -150, 8)
		
		await  get_tree().create_timer(0.25).timeout
		activate_Square_box(hitbox, false)
		
	attack_active = true
	fixed_adress = true
	move_speed = 30
	$Pulsetrigger_Visual.rotation = 0
	$Pulsetrigger_Visual.visible = true
	$Pulsetrigger_Visual.position = Vector2(10, 0)
	
	var pulse = create_tween()
	pulse.set_loops()
	
	pulse.tween_callback(func(): $Pulse_Visual_White.modulate = Color.from_hsv(0.294, 1.0, 1.0, 1.0))
	pulse.tween_interval(0.01)
	
	pulse.tween_callback(func(): $Pulse_Visual_White.modulate = Color.from_hsv(0.8, 1, 1))
	pulse.tween_interval(0.01)
	
	pulse.tween_callback(func(): $Pulse_Visual_White.modulate = Color.from_hsv(0.5, 1, 1))
	pulse.tween_interval(0.01)
	
	pulse.tween_callback(func(): $Pulse_Visual_White.modulate = Color.from_hsv(0.997, 1.0, 1.0, 1.0))
	pulse.tween_interval(0.01)
	
	var t = create_tween().set_parallel(true)
	t.tween_property($Pulsetrigger_Visual, "modulate:a", 1, 0.1)
	t.tween_property($Pulsetrigger_Visual, "position", Vector2(50, 0), 0.08)
	t.tween_property($Pulsetrigger_Visual, "scale", Vector2(0.65, 0.65), 0.06)
	await get_tree().create_timer(0.1).timeout
	var hbx = activate_Square_box(hitbox, true,Vector2(2, 1), Vector2(40, 5), 6, -600, -300, 5)
	
	   
	var hitt = func():
		if attack_id != 1:
			return
		if hit_connected or not attack_active:
			return
		await get_tree().create_timer(0.2).timeout
		hit_connected = true
		print("THE FREAKING ID IS: ", attack_id)
		_hitbox_managment.call()
		
		$Pulse_Visual_White.visible = true
		$Pulsetrigger_Visual.visible = false
		$Pulse_Visual_White.position = Vector2(50, 0)
		
		var tt = create_tween().set_parallel(true)
		tt.tween_property($Pulse_Visual_White, "scale", Vector2(0.65, 0.65), 0)
		tt.tween_property($Pulsetrigger_Visual, "modulate:a", 0, 0)
		tt.tween_property($Pulse_Visual_White, "modulate:a", 1, 0)
		tt.tween_property($Pulse_Visual_White, "position", Vector2(80, 0), 0.08)
		
		await  get_tree().create_timer(0.9).timeout
		
		print(pulse)
		if pulse:
			pulse.kill()
		
		var ts = create_tween().set_parallel(true)
		ts.tween_property($Pulse_Visual_White, "position", Vector2(50, 0), 0.08)
		ts.tween_property($Pulse_Visual_White, "modulate:a", 0, 0.08)
		ts.tween_property($Pulsetrigger_Visual, "modulate:a", 1, 0.08)
		activate_Square_box(hitbox, false)
		
	
	hbx.hit_confirmed.connect(hitt, CONNECT_ONE_SHOT)
	
	await  get_tree().create_timer(1).timeout
	if not hit_connected:
		await  get_tree().create_timer(0.01).timeout
		activate_Square_box(hitbox, false)
	else:
		await  get_tree().create_timer(0.05).timeout
	
	activate_Square_box(hitbox, false)
	var tw = create_tween()
	tw.tween_property($Pulsetrigger_Visual, "modulate:a", 0, 0.08)
	tw.tween_property($Pulsetrigger_Visual, "position", Vector2(-50, 0), 0.08)
	tw.tween_property($Pulsetrigger_Visual, "scale", Vector2(0.65, 0.65), 0.05)
	$Pulsetrigger_Visual.visible = false
	$Pulse_Visual_White.visible = false
	attack_id = 2
	
	fixed_adress = false
	hit_connected = false
	move_speed = 600
	attack_active = false

func super_attack(): #DAÑO: 62
	if ult_ready:
		ult_active = true
		var ulti = ulti_scene.instantiate()
		get_tree().current_scene.add_child(ulti)
		ulti.global_position = global_position
		ulti.player = self
		ulti.facing_right = facing_right
		ulti.super_attack()
		ulti.global_position = global_position
		
		
		await get_tree().create_timer(4).timeout
		
		print("I bet null ", ulti.player)
		ult_ready = false
		ult_damage = 0
		ult_active = false
	else:
		print("YA CAN'T USE SUPER LOL")
