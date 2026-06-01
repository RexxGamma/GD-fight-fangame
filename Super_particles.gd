extends Node2D

var speed := 1
var radius := 40.0
var random_offset = []
var offsets = []
var speeds = []
var pull_strength = []
var velocity = Vector2.ZERO
var smooth = 18.0
var spin_speed = []
var active_count := 0
var ultimae_damage := 0.0
var base_color = Color("3b96ffff")
var ult_color = Color("00ff73ff")
var dmg:int
var freeze_timer = 0.0
var was_ready = false
var current_radius = radius
var target_radius = radius
var ghost_timer = 0.0
var ult_ready = false
@onready var bg = get_tree().current_scene.get_node("ParallaxBackground/Parallax2D/Sprite2D")
@onready var bg2 = get_tree().current_scene.get_node("ParallaxBackground/Parallax2D/Sprite2D2")
@onready var parallax_bg
@export var target: Node2D
var bg_tween: Tween
var ultimo_color_objetivo: Color = Color(1, 1, 1)
var estado_actual_bg: String = "NORMAL"


func _ready():
	for i in range(get_child_count()):
		offsets.append(randf_range(0, TAU))
		speeds.append(randf_range(0.5, 2.0))
		pull_strength.append(randf_range(0.0, 1.0))
		spin_speed.append(randf_range(-10.0, 10.0))
		parallax_bg = get_tree().current_scene.find_child("*", true, false) as ParallaxBackground
		print(parallax_bg)

func _process(delta):
	if not target:
		return
	
	if freeze_timer > 0.0:
		freeze_timer -= delta
		target_radius = radius * 1.5
	else:
		target_radius = radius

	var t = Time.get_ticks_msec() * 0.001
	var tr = clamp(get_parent().ult_damage / 500.0, 0.0, 1.0)
	
	if tr < 1.0:
		was_ready = false
		ult_ready = false
	ghost_timer -= delta
	
	if tr >= 1.0 and not was_ready:
		freeze_timer = 2.0
		was_ready = true
		ult_ready = true
	
	if tr >= 1.0 or target.ult_active:
		target_radius = radius * 1.5
	else:
		target_radius = radius
	for i in range(get_child_count()):
		var p = get_child(i)
		p.rotation += spin_speed[i] * delta
		
		if tr >= 1.0:
			spawn_ghost(p)
			
		update_bg()
		current_radius = lerp(current_radius, target_radius, delta * 8.0)
		
		var angle = t * speeds[i] + offsets[i]
		var orbit_pos = Vector2(cos(angle), sin(angle)) * current_radius
		
		
		if freeze_timer > 0.0:
			angle = offsets[i]
		else:
			angle = t * speeds[i] + offsets[i]
		
		
		if randf() < 0.02:
			orbit_pos += -orbit_pos * randf_range(0.3, 0.8)
		
		var desired = target.global_position + orbit_pos
		
		p.global_position = p.global_position.lerp(desired, 0.15)

		
		p.modulate = base_color.lerp(ult_color, tr)
	
	if ghost_timer <= 0.0:
		ghost_timer = 0.05
		
	update_particles()

func update_particles():
	var damage = get_parent().ult_damage
	dmg = damage
	var target_count = clamp(int(damage / 250.0 * get_child_count()), 0, get_child_count())

	for i in range(get_child_count()):
		get_child(i).visible = i < target_count

func spawn_ghost(p):

	var ghost = Sprite2D.new()

	ghost.texture = p.texture
	ghost.global_position = p.global_position
	ghost.rotation = p.rotation
	ghost.scale = p.scale
	ghost.modulate = p.modulate
	ghost.modulate.a = 0.5
	
	get_tree().current_scene.add_child(ghost)

	var tween = create_tween()

	tween.tween_property(ghost, "modulate:a", 0.0, 0.25)
	tween.parallel().tween_property(ghost, "scale", ghost.scale * 1.2, 0.25)

	tween.finished.connect(ghost.queue_free)

func update_bg():
	if parallax_bg == null: 
		return
	
	# 2. Determinamos el estado de forma clara usando texto
	var estado_siguiente = "NORMAL"
	
	if target.ult_active:
		estado_siguiente = "ACTIVA"
	elif ult_ready and not target.ult_active:
		estado_siguiente = "READY"
	else:
		estado_siguiente = "NORMAL"

	# 3. ¡LA PRUEBA REINA! Si el estado no ha cambiado, congelamos la función aquí
	if estado_siguiente == estado_actual_bg:
		return
		
	# Si llegó aquí, es porque el estado CAMBIÓ en este preciso frame
	estado_actual_bg = estado_siguiente
	
	# Matamos cualquier animación vieja que esté corriendo
	if bg_tween and bg_tween.is_running():
		bg_tween.kill()
	
	# 4. Evaluamos las acciones según el string del estado actual
	match estado_actual_bg:
		"ACTIVA":
			bg_tween = create_tween()
			for capa in parallax_bg.get_children():
				if "modulate" in capa:
					bg_tween.parallel().tween_property(capa, "modulate", Color(0.2, 0.2, 0.2), 0.3)
					
		"READY":
			bg_tween = create_tween()
			for capa in parallax_bg.get_children():
				if "modulate" in capa:
					bg_tween.parallel().tween_property(capa, "modulate", Color(0.6, 0.6, 0.6), 0.5)
					
		"NORMAL":
			# ¡TRANSICIÓN SUAVE REINSTALADA!
			print("¡ESTADO NORMAL DISPARADO! Regresando a la normalidad suavemente.")
			bg_tween = create_tween()
			for capa in parallax_bg.get_children():
				if "modulate" in capa:
					# Cambia el 0.5 por el tiempo en segundos que quieras que dure la transición
					bg_tween.parallel().tween_property(capa, "modulate", Color(1, 1, 1), 0.5).set_trans(Tween.TRANS_SINE)
