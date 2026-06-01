extends "res://player.gd"

func air_up_lazzy():
	velocity.y = 0
	var old_grav = gravity
	attack_active = true
	gravity = 1000
	move_speed = 100
	$Sprite2D.rotation = 0
	$Default_Cube_Visual.visible = true
	$Default_Cube_Visual.position = Vector2(0.0, -10)
	self.activate_Square_box(hitbox, true, Vector2(1, 2), Vector2(0, -50))
	activate_Circle_box(hitbox_S, true, 16, Vector2(0, -20))
	var tween = create_tween().set_parallel(true)
	tween.tween_property($Default_Cube_Visual, "modulate:a", 1.0, 0.15)
	tween.tween_property($Default_Cube_Visual, "position:y", -60, 0.1)
	tween.tween_property($Default_Cube_Visual, "scale", Vector2(0.5, 0.5), 0.15)
	
	await get_tree().create_timer(0.32).timeout
	
	var back = create_tween().set_parallel(true)
	back.tween_property($Default_Cube_Visual, "position:y", 30, 0.15)
	back.tween_property($Default_Cube_Visual, "modulate:a", 0.0, 0.2)
	self.activate_Square_box(hitbox, false)
	activate_Circle_box(hitbox_S, false)
	move_speed = 600
	gravity = old_grav
	attack_active = false
	await back.finished
	$Default_Cube_Visual.visible = false

func down_hard():
	
	attack_active = true
	move_speed = 200
	if current_cube != null:
		current_cube.queue_free()
		
	var cuv = damage_cube_scene.instantiate()
	print(seeing_right)
	cuv.directton = seeing_dir
	cuv.launched_by = self
	get_tree().current_scene.add_child(cuv)
	cuv.global_position = global_position + Vector2(seeing_dir * 40, -30)
	
	current_cube = cuv
	await get_tree().create_timer(0.1).timeout
	move_speed = 600
	await get_tree().create_timer(0.4).timeout
	attack_active = false

func pad_attack():
	attack_active = true
	move_speed = 200
	print(kb_y)
	if current_pad != null:
		current_pad.queue_free()
		
	var pad = pad_scene.instantiate()
	print(seeing_right)
	pad.directton = seeing_dir
	pad.launched_by = self
	get_tree().current_scene.add_child(pad)
	pad.global_position = global_position + Vector2(seeing_dir * 80, -30)
	
	current_pad = pad
	await get_tree().create_timer(0.1).timeout
	move_speed = 600
	await get_tree().create_timer(0.4).timeout
	attack_active = false

func Diagonal_up_hard():
	attack_active = true
	move_speed = 0
	activate_Circle_box(hitbox_S, true, 14.0,Vector2(25, -15))
	$Default_saw_Visual.position = Vector2(10, 20) 
	$Default_saw_Visual.scale = Vector2(0.18, 0.18)
	
	var spin = create_tween()
	spin.set_loops()
	spin.tween_property($Default_saw_Visual, "rotation", rotation, 1.0)

	
	var t = create_tween().set_parallel(true)
	t.tween_property($Default_saw_Visual, "modulate:a",1.0, 0.1)
	t.tween_property($Default_saw_Visual, "modulate:v",0.1, 0.2)
	t.tween_property($Default_saw_Visual, "position:x", 60, 0.3).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_OUT)
	t.tween_property($Default_saw_Visual, "position:y", -60, 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	$Default_saw_Visual.visible = true
	t.tween_callback(func():
	
		activate_Circle_box(hitbox_S, true, 14.0,Vector2( 40, -50))
		).set_delay(0.01)
	
	t.tween_property($Default_saw_Visual, "scale", Vector2(0.35, 0.35), 0.15)
	t.tween_property($Default_saw_Visual, "modulate:a",0.0, 0.1).set_delay(0.25)
	
	await t.finished
	$Default_saw_Visual.visible = false
	activate_Circle_box(hitbox_S,false)
	move_speed = 600
	jump_speed = 1100
	attack_active = false

func hard_jab():
	hard_jab_chain = 0
	attack_active = true
	move_speed = 150
	#Attack 1
	self.activate_Square_box(hitbox, true, Vector2(2, 1.3), Vector2(30, 0))
	var twin = create_tween().set_parallel(true)
	twin.tween_property($Sprite2D, "scale:x", 1.4, 0.03)
	twin.tween_property($Sprite2D, "position:x", 13, 0.03)
	await get_tree().create_timer(0.2).timeout
	
	var back = create_tween()
	activate_Square_box(hitbox, false)
	back.tween_property($Sprite2D, "scale:x", 1.0, 0.07)
	back.tween_property($Sprite2D, "position:x", 0, 0.07)
	
	can_chain = true
	await get_tree().create_timer(0.2).timeout
	can_chain = false
	
	#Attack 2 position
	if hard_jab_chain >= 1:
		velocity.x = 500
		if not seeing_right:
			velocity.x = -500
		activate_Circle_box(hitbox_S, true, 25.0,Vector2(32, -5))
		$Default_Cube_Visual.modulate.a = 0.0
		$Default_Cube_Visual.position = Vector2(10, 20)
		$Default_Cube_Visual.visible = true
		var tween = create_tween().set_parallel(true)
		tween.tween_property($Default_Cube_Visual, "modulate:a",1.0, 0.1)
		tween.tween_property($Default_Cube_Visual,"position:x", 60, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
		tween.tween_property($Default_Cube_Visual, "scale", Vector2(0.4, 0.45), 0.15)
		tween.tween_property($Default_Cube_Visual,"position:y", -80, 0.3).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
		await get_tree().create_timer(0.1).timeout
		var twen = create_tween().set_parallel(true)
		twen.tween_property($Default_Cube_Visual,"position:x", 20, 0.25).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
		twen.tween_property($Default_Cube_Visual, "modulate:a",0.0, 0.15)
		await twen.finished
		$Default_Cube_Visual.visible = false
		activate_Circle_box(hitbox_S, false)
		can_chain = true
		await get_tree().create_timer(0.2).timeout
		can_chain = false
		
		#Attack 3
		if hard_jab_chain >= 2:
			velocity.x = 500
			if not seeing_right:
				velocity.x = -500
			activate_Circle_box(hitbox_S, true, 25.0,Vector2(32, -5))
			$Default_Cube_Visual.modulate.a = 0.0
			$Default_Cube_Visual.position = Vector2(30, -50)
			$Default_Cube_Visual.visible = true
			var twiin = create_tween().set_parallel(true)
			twiin.tween_property($Default_Cube_Visual, "modulate:a",1.0, 0.1)
			twiin.tween_property($Default_Cube_Visual,"position:x", 60, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
			twiin.tween_property($Default_Cube_Visual, "scale", Vector2(0.45, 0.45), 0.15)
			twiin.tween_property($Default_Cube_Visual,"position:y", 30, 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
			await get_tree().create_timer(0.25).timeout
			var twiin_back = create_tween().set_parallel(true)
			twiin_back.tween_property($Default_Cube_Visual,"position:x", -20, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
			twiin_back.tween_property($Default_Cube_Visual, "modulate:a",0.0, 0.1)
			activate_Circle_box(hitbox_S, false)
	attack_active = false
	move_speed = 600

#Quitar SISTEMA de jabs fuertes 

func hard_jab_air():
	air_repeat += 1
	if air_repeat >= 2:
		number_of_airjabs = max_air_jabs
		gravity =  5100
		attack_active = false
		move_speed = 600
		return
	
	#print($Sprite2D.rotation)
	var rott = $Sprite2D.rotation
	gravity =  50
	attack_active = true
	move_speed = 150
	velocity.y = 0
	#Attack 1
	activate_Square_box(hitbox, true,Vector2(2, 1), Vector2(10, 0))
	activate_Circle_box(hitbox_S, true, 18.0,Vector2(40, 10))
	$Colortrigger_visual.position = Vector2(10, 9) 
	
	var t = create_tween().set_parallel(true)
	t.tween_property($Colortrigger_visual, "scale", Vector2(0.8, 0.8), 0.0)
	t.tween_property($Colortrigger_visual, "modulate:a",1.0, 0.1)
	$Colortrigger_visual.visible = true
	t.tween_property($Colortrigger_visual, "position:x", 80, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	await  get_tree().create_timer(0.1).timeout
	activate_Square_box(hitbox, false)
	activate_Circle_box(hitbox_S, true, 18.0,Vector2(64, 10))
	await  get_tree().create_timer(0.13).timeout
	
	var tw = create_tween().set_parallel(true)
	tw.tween_property($Colortrigger_visual, "position:x", -8, 0.16).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tw.tween_property($Colortrigger_visual, "scale", Vector2(0.2, 0.16), 0.15)
	tw.tween_property($Colortrigger_visual, "modulate:v", 0.5, 0.01)
	tw.tween_property($Colortrigger_visual, "modulate:a",0.0, 0.0).set_delay(0.05)
	activate_Square_box(hitbox, true,Vector2(2, 1), Vector2(10, 0))
	activate_Circle_box(hitbox_S, true, 18.0,Vector2(40, 10))
	await tw.finished
	var ts = create_tween()
	ts.tween_property($Colortrigger_visual, "modulate:v", 1.0, 0.0)
	$Colortrigger_visual.visible = false
	activate_Square_box(hitbox, false)
	activate_Circle_box(hitbox_S,false)
	
	can_chain = true
	await get_tree().create_timer(0.1).timeout
	can_chain = false
	
	#Attack 2 position
	if number_of_hard_airjabs >= 1:
		velocity.x = 500
		if not seeing_right:
			velocity.x = -500
		activate_Square_box(hitbox, true,Vector2(2, 1), Vector2(10, 0))
		activate_Circle_box(hitbox_S, true, 18.0,Vector2(40, 10))
		$Default_Cube_Visual.position = Vector2(10, 9) 
		
		var tt = create_tween().set_parallel(true)
		tt.tween_property($Default_Cube_Visual, "scale", Vector2(0.6, 0.6), 0.0)
		tt.tween_property($Default_Cube_Visual, "modulate:a",1.0, 0.1)
		$Default_Cube_Visual.visible = true
		tt.tween_property($Default_Cube_Visual, "position:x", 80, 0.16).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
		await  get_tree().create_timer(0.1).timeout
		activate_Square_box(hitbox, false)
		activate_Circle_box(hitbox_S, true, 18.0,Vector2(64, 10))
		await  get_tree().create_timer(0.15).timeout
		
		var twe = create_tween().set_parallel(true)
		twe.tween_property($Default_Cube_Visual, "position:x", -8, 0.16).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
		twe.tween_property($Default_Cube_Visual, "scale", Vector2(0.2, 0.15), 0.15)
		twe.tween_property($Default_Cube_Visual, "modulate:v", 0.5, 0.01)
		twe.tween_property($Default_Cube_Visual, "modulate:a",0.0, 0.0).set_delay(0.04)
		activate_Square_box(hitbox, true,Vector2(2, 1), Vector2(10, 0))
		activate_Circle_box(hitbox_S, true, 18.0,Vector2(40, 10))
		await twe.finished
		
		var ta = create_tween()
		ta.tween_property($Default_Cube_Visual, "modulate:v", 1.0, 0.1)
		$Default_Cube_Visual.visible = false
		activate_Square_box(hitbox,  false)
		activate_Circle_box(hitbox_S, false)
		$Sprite2D.rotation = rott
	
	print("it come")
	gravity =  5100
	attack_active = false
	move_speed = 500

func idle_hard_air():
	attack_active = true
	print($Default_Cube_Visual.position) 
	$Sprite2D.rotation = 0
	$Default_Cube_Visual.visible = true
	$Default_Cube_Visual.position = Vector2( 60, -25)
	
	velocity.y = 0
	gravity = 3000
	move_speed = 200
	activate_Square_box(hitbox, true, Vector2( 1.4, 1.4), Vector2(10, 0))
	activate_Circle_box(hitbox_S, true, 10, Vector2(60, -25))
	$hitboxxS.position = Vector2( 1, -25)
	await get_tree().create_timer(0.1).timeout
	if countable_air_attacks < max_jump_attacks and using_air_jumpattack == false:
		
		using_air_jumpattack = true
		countable_air_attacks += 1
		velocity.y = -1000
	var to = create_tween().set_parallel(true)
	to.tween_property($Default_Cube_Visual, "modulate:a", 1.0, 0.15)
	to.tween_property($Default_Cube_Visual, "position", Vector2( 60, 68), 0.45).set_trans(Tween.TRANS_ELASTIC)
	to.tween_property($hitboxxS, "position", Vector2( 0, 68), 0.45).set_trans(Tween.TRANS_ELASTIC)
	activate_Circle_box(hitbox_S, true, 15, Vector2(60, 1))
	to.tween_property($Default_Cube_Visual, "scale", Vector2( 0.55, 0.55), 0.15)
	
	
	await to.finished
	var t = create_tween()
	t.tween_property($Default_Cube_Visual, "modulate:a", 0.0, 0.1)
	using_air_jumpattack = false
	activate_Square_box(hitbox, false)
	activate_Circle_box(hitbox_S, false)
	$hitboxxS.position = Vector2( 0, 0)
	attack_active = false
	gravity = 5100
	move_speed = 600

func air_down_hard():
	
	attack_active = true
	move_speed = 100
	
	$Sprite2D.rotation = 25.1908855438232
	$Default_Cube_Visual.rotation = 1.0
	$Default_Cube_Visual.modulate.a = 0.0
	$Default_Cube_Visual.position = Vector2(36, -5)
	$Default_Cube_Visual.visible = true
	if countable_air_attacks < max_jump_attacks and using_air_jumpattack == false:
		
		using_air_jumpattack = true
		countable_air_attacks += 1
		velocity.y = -1100
	
	#LAS 2 HITBOXES pegan al mismo tiempo.Se tiene que COMPARTIR el daño
		activate_Square_box(hitbox, true, Vector2(1, 2), Vector2(0, 60))
		activate_Circle_box(hitbox_S, true, 23.0,Vector2(12, 40))
		var spin = create_tween()
		if seeing_right:
			spin.tween_property($Default_Cube_Visual, "rotation", rotation, 0.5)
		else:
			spin.tween_property($Default_Cube_Visual, "rotation", rotation, 0.5)
		
		var tween = create_tween().set_parallel(true)
		tween.tween_property($Default_Cube_Visual, "modulate:a",1.0, 0.2)
		tween.tween_property($Default_Cube_Visual,"position:x", 26, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
		tween.tween_property($Default_Cube_Visual, "scale", Vector2(0.5, 0.5), 0.15)
		tween.tween_property($Default_Cube_Visual,"position:y", 80, 0.25).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
		await get_tree().create_timer(0.1).timeout
		var twen = create_tween().set_parallel(true)
		twen.tween_property($Default_Cube_Visual,"position:x", -10, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
		twen.tween_property($Default_Cube_Visual, "modulate:a",0.0, 0.1).set_delay(0.25)
		
		await twen.finished
	activate_Circle_box(hitbox_S, false)
	activate_Square_box(hitbox, false)
	attack_active = false
	move_speed = 600
	$Default_Cube_Visual.visible = false
	using_air_jumpattack = false

func diagonal_air_down():
	attack_active = true
	var blackorb = blackorb_scene.instantiate() 
	blackorb.global_position = global_position
	get_parent().add_child(blackorb)
	
	velocity.y = 1800
	activate_Circle_box(hitbox_S, true, 28.0,Vector2(0, 0))
	if is_on_floor():
		activate_Circle_box(hitbox_S, false)
	await get_tree().create_timer(0.3).timeout
	activate_Circle_box(hitbox_S, false)
	attack_active = false
	can_flip = true

func air_down_hard(): #DAÑO: 26
	#print($Sprite2D.rotation)
	$Colortrigger_visual.position = Vector2( 0, 9) 
	gravity =  1100
	attack_active = true
	move_speed = 250
	velocity.y = 0
	
	var t = create_tween().set_parallel(true)
	t.tween_property($Colortrigger_visual, "scale", Vector2(0.8, 0.8), 0.0)
	t.tween_property($Colortrigger_visual, "modulate:a",1.0, 0.1)
	$Colortrigger_visual.visible = true
	t.tween_property($Colortrigger_visual, "position:y", 80, 0.13).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	await  get_tree().create_timer(0.04).timeout
	activate_Square_box(hitbox, true,Vector2( 2, 5), Vector2( 0, 60), 26, -10, -300)
	await  get_tree().create_timer(0.18).timeout
	
	var tw = create_tween().set_parallel(true)
	tw.tween_property($Colortrigger_visual, "position:y", -8, 0.07).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tw.tween_property($Colortrigger_visual, "scale", Vector2(0.2, 0.15), 0.1)
	tw.tween_property($Colortrigger_visual, "modulate:v", 0.1, 0.0)
	tw.tween_property($Colortrigger_visual, "modulate:a",0.0, 0.0).set_delay(0.02)
	activate_Square_box(hitbox, false)
	activate_Circle_box(hitbox_S,false)
	await  get_tree().create_timer(0.08).timeout
	var ts = create_tween()
	ts.tween_property($Colortrigger_visual, "modulate:v", 1.0, 0.0)
	$Colortrigger_visual.visible = false
	attack_active = false
	move_speed = 600
	gravity =  5100

func diagonal_down_air():  #DAÑO: 19
	attack_impulse = 700 if seeing_right else -700
	fixed_adress = true
	attack_active = true
	$Sprite2D.rotation = 6.56241893768311
	$Pulsetrigger_Visual.visible = true
	$Pulsetrigger_Visual.position = Vector2(0, 0)
	$Pulsetrigger_Visual.rotation = 0
	$Pulsetrigger_Visual.scale = Vector2(0.4, 0.4)
	print(velocity.x)
	gravity = 3000
	velocity.y = 0
	activate_Circle_box(hitbox_S, true, 16, Vector2(30, 30), 19, 100)
	
	use_impulse = true
	
	var t = create_tween().set_parallel(true)
	t.tween_property($Pulsetrigger_Visual, "modulate:a", 1.0, 0.1)
	t.tween_property($Pulsetrigger_Visual, "position", Vector2( 40, 44), 0.2)
	t.tween_property($Pulsetrigger_Visual, "scale", Vector2( 0.9, 0.9), 0.1)
	await get_tree().create_timer(0.2).timeout
	activate_Circle_box(hitbox_S, true, 19, Vector2(40, 50))
	
	await get_tree().create_timer(0.1).timeout
	var tt = create_tween()
	activate_Square_box(hitbox, false)
	activate_Circle_box(hitbox_S, false)
	tt.tween_property($Pulsetrigger_Visual, "modulate:a", 0.0, 0.1)
	$Pulsetrigger_Visual.visible = false
	use_impulse = false
	attack_impulse = 1
	gravity = 5100
	attack_active = false
	can_flip = true

func diagonal_up_air(): #DAÑO: 20
	attack_impulse = 450 if seeing_right else -450
	attack_active = true
	gravity = 2600
	velocity.y = 0
	$Sprite2D.rotation = 6.56241893768311
	$Default_attack.visible = true
	$Default_attack.position = Vector2(0, 0)
	$Default_attack.rotation = 0
	$Default_attack.scale = Vector2( 1, 0.95)
	
	activate_Square_box(hitbox, true, Vector2( 1.4, 1.4), Vector2(35, -35), 20, -200, -100)
	var t = create_tween().set_parallel(true)
	t.tween_property($Default_attack, "modulate:a", 1.0, 0.1)
	t.tween_property($Default_attack, "rotation", -1, 0.1)
	t.tween_property($Default_attack, "position", Vector2( 40, -40), 0.2)
	await get_tree().create_timer(0.05).timeout
	velocity.y = -600
	use_impulse = true
	await get_tree().create_timer(0.15).timeout
	activate_Square_box(hitbox, true, Vector2(2, 2), Vector2(45, -45), 20, -200, -100)
	
	await get_tree().create_timer(0.1).timeout
	var tt = create_tween()
	activate_Square_box(hitbox, false)
	activate_Circle_box(hitbox_S, false)
	tt.tween_property($Default_attack, "modulate:a", 0.0, 0.1)
	$Default_attack.visible = false
	gravity = 5100
	attack_active = false
	use_impulse = false

func diagonal_floor_down(): #DAÑO: 15 TOTAL: 18
	attack_active = true
	move_speed = 200
	gravity = 1100
	$Colortrigger_visual.rotation = 1.0
	$Colortrigger_visual.modulate.a = 0.0
	$Colortrigger_visual.position = Vector2( -10, 20)
	$Colortrigger_visual.visible = true
	$Colortrigger_visual.scale = Vector2( 0.4, 0.4)
	
	var tt = create_tween().set_parallel(true)
	tt.tween_property($Colortrigger_visual, "modulate:a",1.0, 0.1)
	tt.tween_property($Colortrigger_visual, "scale", Vector2(0.9, 0.9), 0.15)
	tt.tween_property($Colortrigger_visual,"position:x", 100, 0.24).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	tt.tween_property($Colortrigger_visual,"position:y", 10, 0.1).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN).set_delay(0.1)
	tt.tween_property($Colortrigger_visual, "scale", Vector2(0.5, 0.2), 0.15).set_delay(0.15)
	activate_Square_box(hitbox, false)
	await get_tree().create_timer(0.1).timeout
	activate_Square_box(hitbox, true, Vector2( 3, 2.5), Vector2( 0, 10), 15, -400, -600)
	await get_tree().create_timer(0.1).timeout
	activate_Square_box(hitbox, false)
	await get_tree().create_timer(0.01).timeout
	activate_Square_box(hitbox, true, Vector2( 3, 2.4), Vector2( 40, 10), 3, -100, 5)
	
	var twen = create_tween().set_parallel(true)
	twen.tween_property($Colortrigger_visual,"position:x", 10, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	twen.tween_property($Colortrigger_visual, "modulate:a",0.0, 0.1)
	
	await get_tree().create_timer(0.04).timeout
	activate_Square_box(hitbox, false)
	print(velocity)
	attack_active = false
	move_speed = 600
	gravity = 5100

func up(): #DAÑO: 18
	attack_active = true
	move_speed = 100
	$Default_attack_2.position = Vector2(0, 0)
	$Default_attack_2.visible = true
	$Default_attack_2.rotation = -115
	activate_Square_box(hitbox, true, Vector2(2, 2.5), Vector2(0, -30), 18, -500, 500)
	var t = create_tween().set_parallel(true)
	t.tween_property($Default_attack_2, "modulate:a", 1.0, 0.15)
	t.tween_property($Default_attack_2, "position", Vector2(-6, -40), 0.06)
	
	await get_tree().create_timer(0.3).timeout
	
	var tt = create_tween().set_parallel(true)
	tt.tween_property($Default_attack_2,"modulate:a", 0.0, 0.1)
	tt.tween_property($Default_attack_2, "position", Vector2(-6, 30), 0.1)
	await tt.finished
	$Default_attack_2.visible = false
	activate_Square_box(hitbox, false)
	move_speed = 600
	attack_active = false
	can_flip = true


func idle_hard_up():  #DAÑO: 26
	velocity.y = 0
	var old_grav = gravity
	attack_active = true
	gravity = 1700
	move_speed = 200
	$Sprite2D.scale = Vector2( 1, 1)
	$Sprite2D.rotation = 0
	activate_Square_box(hitbox, true, Vector2(3, 2), Vector2(0, -30), 26, 0, 470, 8)
	
	var twedn = create_tween().set_parallel(true)
	twedn.tween_property($Sprite2D, "scale:y", 1.4, 0.03)
	twedn.tween_property($Sprite2D, "position:y", -13, 0.03)
	
	await get_tree().create_timer(0.3).timeout
	
	var back = create_tween().set_parallel(true)
	back.tween_property($Sprite2D, "scale:y", 1.0, 0.05)
	back.tween_property($Sprite2D, "position:y", 0, 0.05)
	self.activate_Square_box(hitbox, false)
	move_speed = 600
	gravity = old_grav
	attack_active = false


func diagonal_hard_down_running(): #DAÑO: 32 #BAJAR DAÑO!!!!!!!!!!
	attack_active = true
	
	$Colortrigger_visual.rotation = 1.0
	$Colortrigger_visual.modulate.a = 0.0
	$Colortrigger_visual.position = Vector2(16, -5)
	$Colortrigger_visual.visible = true
	
	
	var t = create_tween().set_parallel(true)
	t.tween_property($Colortrigger_visual, "modulate:a",1.0, 0.1)
	t.tween_property($Colortrigger_visual,"position:x", 70, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	t.tween_property($Colortrigger_visual, "scale", Vector2(0.7, 0.7), 0.15)
	t.tween_property($Colortrigger_visual,"position:y", 30, 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	
	await  get_tree().create_timer(0.05).timeout
	activate_Circle_box(hitbox_S, true, 25.0,Vector2(40, 0), 32, 40, -800)
	move_speed = 300
	await  get_tree().create_timer(0.05).timeout
	move_speed = 200
	await  get_tree().create_timer(0.05).timeout
	move_speed = 100
	activate_Circle_box( hitbox_S, false)
	var tt = create_tween()
	tt.tween_property($Colortrigger_visual,"position", Vector2(10, 30), 0.07).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	tt.tween_property($Colortrigger_visual, "modulate:a", 0, 0.05)
	await  get_tree().create_timer(0.05).timeout
	move_speed = 600
	attack_active = false


func diagonal_floor_down(): #DAÑO: 15 TOTAL: 18
	attack_active = true
	move_speed = 200
	gravity = 1100
	$Colortrigger_visual.rotation = 1.0
	$Colortrigger_visual.modulate.a = 0.0
	$Colortrigger_visual.position = Vector2( -10, 20)
	$Colortrigger_visual.visible = true
	$Colortrigger_visual.scale = Vector2( 0.4, 0.4)
	
	var tt = create_tween().set_parallel(true)
	tt.tween_property($Colortrigger_visual, "modulate:a",1.0, 0.1)
	tt.tween_property($Colortrigger_visual, "scale", Vector2(0.9, 0.9), 0.15)
	tt.tween_property($Colortrigger_visual,"position:x", 100, 0.24).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	tt.tween_property($Colortrigger_visual,"position:y", 10, 0.1).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN).set_delay(0.1)
	tt.tween_property($Colortrigger_visual, "scale", Vector2(0.5, 0.2), 0.15).set_delay(0.15)
	activate_Square_box(hitbox, false)
	await get_tree().create_timer(0.1).timeout
	activate_Square_box(hitbox, true, Vector2( 3, 2.5), Vector2( 0, 10), 15, -400, -600)
	await get_tree().create_timer(0.1).timeout
	activate_Square_box(hitbox, false)
	await get_tree().create_timer(0.01).timeout
	activate_Square_box(hitbox, true, Vector2( 3, 2.4), Vector2( 40, 10), 3, -100, 5)
	
	var twen = create_tween().set_parallel(true)
	twen.tween_property($Colortrigger_visual,"position:x", 10, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	twen.tween_property($Colortrigger_visual, "modulate:a",0.0, 0.1)
	
	await get_tree().create_timer(0.04).timeout
	activate_Square_box(hitbox, false)
	print(velocity)
	attack_active = false
	move_speed = 600
	gravity = 5100


#REUTILIZAR ATAQUES
