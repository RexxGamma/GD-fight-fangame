extends CharacterBody2D
class_name playerBase

@export var suma = 1
var Input_acsiss = (Input.get_axis("move_left","move_right"))
var move_speed: float = 600
var friction = 620
var air_friction = 1500
var aceleration = 2500
var air_acceleration = 2500
var jump_speed:float = 1100
var seeing_right = true
var gravity:float = 5100
var rotation_speed = 415
var can_dash = true
var attack_active = false
var countable_air_attacks = 0
var max_jump_attacks = 1
const max_air_jabs = 2
var air_repeat = 0
var using_air_jab = false
var using_air_jumpattack = false
var jab_chain = 0
var hard_jab_chain = 0
var number_of_airjabs = 0
const max_jab_chain = 3
var can_chain = false
var orb_scene = preload("res://Double_jump_orb.tscn")
var jump_count = 05
const max_jump_counts = 1
enum state {idle,attacking,dashing,moving,hitsun, die}
var current_state = state.idle 
var hitstun_time = 0.37
var kb_x = 800
var kb_y = 1200
var seeing_dir = 1
var can_flip = true
var jumped_still = false
var was_on_floor = true
var rotating = false
var doing_attack_anim = false
var now_on_floor = is_on_floor()
var fixed_adress = false
@onready var hittbox: hitbox = $hitboxQ
var hb = hitbox
var attack_impulse = 1
var use_impulse = false
var hit_connected = false
var attack_id = 3
var changing_direction = false
var last_Input = 1
var hitstop_frames = 0.0
var facing_right = true
var air_dashes = 0
const max_air_dashes = 1
const max_spam_dash = 4
var spam_dashes = 0
var dash_timer = 0.0
var start_dash_timer = 0.0
var ult_damage := 0.0
var ult_max := 500.0
var ult_ready = false
var aura_particles = preload("res://Super_particles.tscn")
var active_count := 0
@onready var aura_node = get_node_or_null("Orbit")
var ult_active = false
var lifes = 3
const max_shields = 2
var current_shields = 2
var vulnerable_max_s = 4.0
var last_shield = max_shields
enum shieldphase { PHASE_DEFAULT_1, PHASE_DANGER_2, PHASE_GETOUT_3, VULNERABLE}
var current_phase = shieldphase.PHASE_DEFAULT_1
var kb_multiplier = 0.0
var explosion_scene = preload("res://mini_explosion.tscn")
var cam
var change_dir_accel = 15
var Change_dir_slide = 12000
var have_buff = false

func apply_hitstop(frames):
	hitstop_frames = frames
	set_deferred("process_mode", Node.PROCESS_MODE_DISABLED)
	await get_tree().create_timer(frames).timeout
	process_mode = Node.PROCESS_MODE_INHERIT

func register_hit():
	if not attack_active:
		return
	if ult_damage >= ult_max:
		ult_ready = true

func _ready() -> void:
	aura_node = aura_particles.instantiate()
	add_child(aura_node)

	aura_node.top_level = true
	aura_node.global_position = global_position
	aura_node.target = self
	aura_node.visible = true

func _physics_process(delta):
	$hurtbox.owner_player = self
	hittbox.fixt_addr = fixed_adress
	var Input_axis = (Input.get_axis("move_left","move_right"))
	Input_acsiss = Input_axis
	
	var current_input = Input_axis
	if not is_on_floor():
		if Input_axis != 0:
			rotating = true
	else:
		rotating = false
	was_on_floor = now_on_floor
	
	if last_Input != current_input:
		changing_direction = true
	else:
		changing_direction = false
	
	last_Input = current_input
	
	if attack_active:
		if use_impulse:
			Input_acsiss = 0
			velocity.x = attack_impulse
		else:
			velocity.x = move_speed * Input_axis
	
	if Input.is_action_pressed("move_right"):
		facing_right = true
	elif Input.is_action_pressed("move_left"):
		
		facing_right = false
	#MAQUINA DE ESTADOS
	match current_state:
		state.idle,state.moving:
			
			if current_state != state.hitsun:
				if is_on_floor():
					# 1. ¿Sueltas el control? FRENO SECO INMEDIATO (Ignora todo lo demás)
					if Input_axis == 0:
						velocity.x = move_toward(velocity.x, 0, 20000 * delta)
					
					# 2. ¿Presionas el lado contrario al que vas? Derrape
					elif changing_direction:
						velocity.x = move_toward(velocity.x, 0, Change_dir_slide * delta)
					
					# 3. ¿Estás caminando normal? Acelera
					else:
						velocity.x = move_toward(velocity.x, Input_axis * move_speed, aceleration * delta)
				else:
					# Tu lógica del aire se queda igual
					if changing_direction and abs(velocity.x) < 15:
						velocity.x = move_toward(velocity.x, 0, change_dir_accel * delta)
					else:
						velocity.x = move_toward(velocity.x, Input_axis * move_speed, air_acceleration * delta)
			#CONDICIONES PARA CAMBIAR DE ESTADOs
			if Input.is_action_pressed("jump") and not attack_active:
				if is_on_floor():
					print("JUMPED")
					velocity.y = -jump_speed
			if Input.is_action_just_pressed("jump")  and not attack_active:
				if is_on_floor() or jump_count < max_jump_counts:
					velocity.y = -jump_speed
					jump_count += 1
					if jump_count == max_jump_counts:
						if not is_on_floor():
							#DOBLE SALTO
							var orb = orb_scene.instantiate() 
							orb.global_position = global_position
							get_parent().add_child(orb)
						
			if Input.is_action_just_pressed("dash")and can_dash:
				current_state = state.dashing
				dash()
			if Input.is_action_just_pressed("hard_atack") or Input.is_action_just_pressed("lazzy_atack"):
				_read_attack_input()
		
		state.dashing:
			pass
		
		state.attacking:
			if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
				current_state = state.moving 
		
		state.hitsun:
			print("Ya're in HITSTUN")
			move_speed = 600
			gravity = 5100
			attack_active = false
			$Sprite2D.scale = Vector2(1, 1)
			$Sprite2D.modulate = Color("ffffffff")
			if is_on_floor():
				velocity.x = move_toward(velocity.x, 0, 620 * delta)
			apply_hitstun()
		
		state.die:
			$Sprite2D.visible = false
			gravity = 0
			move_speed = 0
			
	
	
	match current_phase:
		shieldphase.PHASE_DEFAULT_1:
			kb_multiplier = 1.0
		shieldphase.PHASE_DANGER_2:
			kb_multiplier = 1.4
		shieldphase.PHASE_GETOUT_3:
			kb_multiplier = 1.8
		shieldphase.VULNERABLE:
			kb_multiplier = 2.3
	
	if not seeing_right:
		seeing_dir = -1
	else:
		seeing_dir = 1
	
	#QUITAR DESPUES DEL PLAYRESTING    #QUITAR DESPUES DEL PLAYRESTING
	#QUITAR DESPUES DEL PLAYRESTING    #QUITAR DESPUES DEL PLAYRESTING
	if Input.is_action_just_pressed("slowmo"):
		if Engine.time_scale == 1.0:
			Engine.time_scale = 0.3
		else:
			Engine.time_scale = 1.0
	
#QUITAR DESPUES DEL PLAYRESTING     #QUITAR DESPUES DEL PLAYRESTING
#QUITAR DESPUES DEL PLAYRESTING   jump_count  #QUITAR DESPUES DEL PLAYRESTING
	
	if is_on_floor():
		jump_count = 0
		countable_air_attacks = 0
		air_repeat = 0
		air_dashes = 0
	
	start_dash_timer += delta
	if Input.is_action_just_pressed("dash"):
		start_dash_timer = 0
	
	if spam_dashes > 0 and start_dash_timer >= 0.5:
		dash_timer += delta
		if dash_timer >= 1.0:
			spam_dashes -= 1
			dash_timer = 0.0
	
	if current_shields == shieldphase.PHASE_DANGER_2:
		hitstun_time = 0.45
	elif current_shields == shieldphase.PHASE_GETOUT_3:
		hitstop_frames = 0.5
	elif current_shields == shieldphase.VULNERABLE:
		hitstop_frames = 0.56
	if is_on_floor() and spam_dashes < max_spam_dash:
		can_dash = true
	
	#print($"Buff cooldown".wait_time)
	
	#if $"Buff cooldown".wait_time <= 3.0:
		
		#have_buff = false
		#move_speed -= 80
		#print("slkdlkslkdsk")
	
	if attack_active and can_chain:
		if Input.is_action_just_pressed("lazzy_atack"):
			jab_chain += 1
			print("+1 JAB")
			if not is_on_floor():
				number_of_airjabs += 1
				print("+1 AIR JAB")
	
	#FUNCIONES EN SEGUNDO PLANO
	
	show_walk_particles()
	rotation(delta)
	if current_state != state.dashing:
		apply_gravity(delta)
	flip()
	move_and_slide() 
	register_hit()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_P:
		# Captura el viewport actual del juego
		var capture = get_viewport().get_texture().get_image()
		# Lo guarda directamente en la carpeta raíz del proyecto
		var error = capture.save_png("res://portada_perfecta.png")
		
		if error == OK:
			print("--- ¡PORTADA GUARDADA CON ÉXITO EN TU CARPETA! ---")
		else:
			print("Error al guardar la imagen: ", error)


func apply_gravity(delta):
	if not is_on_floor(): 
		velocity.y += gravity * delta
	if current_state == state.dashing:
		return

func activate_Square_box(class_type:GDScript, activated: bool, modif_scale = Vector2(1, 1), modif_position = Vector2(0, 0), damage_val = 10, kb_x_val = 0, kb_y_val = 0, shk_pawa = 0):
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
				shape.scale = modif_scale
				shape.position = modif_position
				son.damage = damage_val
				son.kbX_bonus = kb_x_val
				son.kbY_bonus = kb_y_val
				son.shake_power = shk_pawa
				return son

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
				return son

func _read_attack_input():
	var move_x = Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right")
	var see_up = Input.is_action_pressed("see_up")
	var see_dwn = Input.is_action_pressed("down")
	var attack_lzzy = Input.is_action_pressed("lazzy_atack")
	var attack_hrd = Input.is_action_pressed("hard_atack")
	var suprr_atk = Input.is_action_pressed("super")
	var is_onair = !is_on_floor()
	var id = 0
	
	if current_state == state.hitsun:
		return
	
	if attack_active:
		return
	
	if ult_active:
		return
	
	if attack_lzzy: id +=1
	if attack_hrd: id +=2
	if suprr_atk: id += 6
	
	if move_x: id +=20
	if see_up: id += 10
	if see_dwn: id += 40
	if is_onair: id += 100
	
	await get_tree().create_timer(0.05).timeout
	select_attack(id)

func select_attack(id):
	pass

func flip():
	if attack_active:
		return
	var old_dir = seeing_right
	
	if current_state == state.idle:
		seeing_right = old_dir
	
	if Input_acsiss != 0 and (Input_acsiss > 0) != seeing_right:
		scale.x *= -1
		seeing_right = not seeing_right

func rotation(delta):
	if attack_active or doing_attack_anim:
		return
	
	if current_state == state.dashing:
		return
	
	if not is_on_floor():
		if rotating:
			$Sprite2D.rotation_degrees += 420 * delta
		else:
			rotaion_anim(delta)
	else:
		var target = round($Sprite2D.rotation_degrees / 90) * 90
		var diff = target - $Sprite2D.rotation_degrees
		$Sprite2D.rotation_degrees += diff * 18 * delta
		if is_on_floor() and abs($Sprite2D.scale.x - 1) > 0.01:
			var t = create_tween()
			t.tween_property($Sprite2D, "scale", Vector2(1, 1), 0.1)

func rotaion_anim(delta):
	var vy = velocity.y
	
	if vy < 0:
		# subiendo → estirado vertical
		$Sprite2D.scale.y = lerp($Sprite2D.scale.y, 1.3, 6 * delta)
		$Sprite2D.scale.x = lerp($Sprite2D.scale.x, 0.8, 6 * delta)
	
	elif vy > 0:
		# cayendo → aplastado vertical
		$Sprite2D.scale.y = lerp($Sprite2D.scale.y, 0.65, 9 * delta)
		$Sprite2D.scale.x = lerp($Sprite2D.scale.x, 1.6, 6 * delta)
	
	if vy >= 950:
		$Sprite2D.rotation = 0
		$Sprite2D.scale = $Sprite2D.scale.lerp(Vector2.ONE, 28 * delta)
		var correct_scale = create_tween()
		print("JKDKSKKDSKD")
		correct_scale.tween_property($Sprite2D, "scale", Vector2(1, 1), 0.1)

func dash():
	print("GRAVEDADADADADAD ", gravity, " AND JUMOSPEPPEPEPEPEPPEPSPSPSPSPSED ", jump_speed)
	if air_dashes == max_air_dashes and not is_on_floor():
		can_dash = false
		
	if current_state == state.hitsun:
		return
		
	if attack_active or ult_active:
		current_state = state.idle
		print("ya can't dash")
		return
		
	if is_on_floor():
		spam_dashes += 1
	else:
		air_dashes += 1
		
	if air_dashes > 0:
		spam_dashes += 1
		
	# ¡EL GANCHO RECTIFICADO!
	if Input.is_action_just_pressed("dash") and can_dash:
		print("i'm dashin'")
		can_dash = false
		# APAGAMOS LA HURTBOX AQUÍ (Solo cuando de verdad inicia el dash)
		$hurtbox.set_deferred("monitoring", false)
		$hurtbox.set_deferred("monitorable", false)
		
		$Sprite2D.rotation = 0
		var dir = 1 if seeing_right else -1
		
		velocity.x = dir * 900
		velocity.y = 0
		
		var t = create_tween()
		t.tween_property($Sprite2D,"scale",Vector2(1.5, 0.7),0.05)
		t.tween_property($Sprite2D,"scale",Vector2(1.0, 1.0),0.05).set_delay(0.07)
		
		# Esperamos los 0.07 segundos de velocidad pura
		await get_tree().create_timer(0.07).timeout
		
		# ENCENDEMOS LA HURTBOX DE NUEVO
		$hurtbox.set_deferred("monitoring", true)
		$hurtbox.set_deferred("monitorable", true)
		
		await get_tree().create_timer(0.15).timeout
		
		if seeing_right:
			velocity.x = 500
		else:
			velocity.x = -500
		current_state = state.idle

func apply_knockback(hit_position, bonus_x = 0, bonus_y = 0, fix_adRess = false):
	var diff = global_position - hit_position
	
	print("aslkdksd    ", fix_adRess)
	
	var dir_x
	if fix_adRess:
		dir_x = sign(diff.x)
		if dir_x == 0:
			dir_x = 1
	else:
		dir_x = diff.normalized().x
	
	# EJE X
	velocity.x = dir_x * (kb_x + bonus_x) * kb_multiplier
	
	# EJE Y
	if abs(diff.y) < 20:
		velocity.y = -((kb_y + bonus_y) * 0.5) * kb_multiplier
	else:
		velocity.y = -(kb_y + bonus_y) * kb_multiplier

func flash():
	$Sprite2D.material.set("shader_parameter/flash", 1.0)
	
	var flash_cube = create_tween()
	
	flash_cube.tween_method(
		func(value):
			$Sprite2D.material.set("shader_parameter/flash", value),
			1.0,
			0.0,
			0.08
		)

func show_walk_particles():
	if abs(velocity.x) > 10 and is_on_floor():
		$WalkParticles.emitting = true
	else:
		$WalkParticles.emitting = false
	
	if current_state == state.dashing:
		$WalkParticles.emitting = false

func die():
	queue_free()

func respawn():
	$AnimatedSprite2D.visible = true
	$AnimatedSprite2D.play("Death")
	velocity = Vector2.ZERO
	lifes -= 1
	current_state = state.die
	$AudioStreamPlayer.play()
	ult_damage = 0
	print("YA DIED JAJAJJAJAAJJ")
	current_shields = 2
	await get_tree().create_timer(1).timeout
	gravity = 5100
	move_speed = 600
	current_state = state.idle
	global_position = Vector2( 0, 0)
	$Sprite2D.visible = true
	if lifes <= 0:
		die()

func check_phase_change(_dmg_receiv = 0):
	if current_state == state.die:
		return
	
	if current_phase == shieldphase.VULNERABLE:
		return
	
	
	if current_shields == 2 and _dmg_receiv >= 170:
		$ShieldBreak.play()
		current_shields = 1
		print("YA'RE DUMB? HE BORKED YA FIRST SHIELD!")
		on_vulnerable_state()
		
		await get_tree().create_timer(1).timeout
	
	
	elif current_shields == 1 and _dmg_receiv >= 380:
		$ShieldExplosn.emiting = true
		$ShieldBreak.play()
		current_shields = 0
		print("YOU'RE DUMB? YOU WILL DIE! YA DON'T HAVE SHIELDS!")
		on_vulnerable_state()

func on_vulnerable_state():
	current_phase = shieldphase.VULNERABLE
	print("YA AREN'T INVULNERABLE,YA ARE IN VULNERABLE STATE1")
	
	await get_tree().create_timer(vulnerable_max_s).timeout
	heal_shield()

func heal_shield():
	if current_state == state.die:
		
		return
	if current_shields == 1:
		current_phase = shieldphase.PHASE_DANGER_2
		print("YA HAVE SHIELDS AGAIN,WLECOME TO PHASE 2!")
	elif current_shields == 0:
		current_phase = shieldphase.PHASE_GETOUT_3
		print("WELCOME TO THE HELL OF PHASE 3")
		start_explosion_loop()
	

func start_explosion_loop():
	if not $ExplosionTimer.timeout.is_connected(_on_explosion_timer_timeout):
		$ExplosionTimer.timeout.connect(_on_explosion_timer_timeout)
	
	$ExplosionTimer.start()
	print("LETS EXPLODE, 20 SECONDS LEFT")
	_on_explosion_timer_timeout()

func _on_explosion_timer_timeout():
	if current_phase == shieldphase.PHASE_GETOUT_3 and current_state != state.die:
		var exp = explosion_scene.instantiate()
		exp.creador = self
		exp.global_position = global_position
		get_tree().current_scene.add_child(exp)
		
		print("¡PUM! Mini explosión defensiva generada.")
		cam = get_tree().root.find_child("camera", true, false)
		if cam: 
			cam.apply_shake(12)

func spawn_ghost(p: Sprite2D):
	if p == null or p.texture == null or not p.visible or p.modulate.a <= 0.0:
		print("kmsmdmsdmk")
		return

	var ghost = Sprite2D.new()
	ghost.texture = p.texture
	
	
	ghost.global_position = p.global_position
	ghost.global_rotation = p.global_rotation
	ghost.global_scale = p.global_scale
	
	
	ghost.modulate = Color("62e9ecff")
	ghost.modulate.a = 0.5
	ghost.flip_h = p.flip_h
	ghost.flip_v = p.flip_v
	
	get_tree().current_scene.add_child(ghost)
	
	
	ghost.z_index = p.z_index - 1
	print("lslkfdlkslkds=)=·$)$)=)·)$=)·=)$)·)$)!)=)=)=SIODOISJFJKDKJSAKJDJKA")
	
	var tween = create_tween()
	tween.tween_property(ghost, "modulate:a", 0.0, 0.25)
	tween.parallel().tween_property(ghost, "scale", ghost.scale * 1.2, 0.25)

	tween.finished.connect(ghost.queue_free)

func apply_hitstun():
	current_state = state.hitsun
	await get_tree().create_timer(hitstun_time).timeout
	if Input_acsiss == 0:
		current_state = state.idle
	else:
		current_state = state.moving
