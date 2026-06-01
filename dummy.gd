extends CharacterBody2D
var gravity = 5100
var friction = 4000
var in_knockback = false
var kb_x = 800
var kb_y = 1200
var fixed_adress = false
var hitstop_frames = 0
var lifes = 3
enum state {idle,attacking,dashing,moving,hitsun, die}
var current_state = state.idle

func apply_hitstop(frames):
	hitstop_frames = frames
	print("FRAMES ASJDJSJFJ", hitstop_frames)
	set_deferred("process_mode", Node.PROCESS_MODE_DISABLED)
	await get_tree().create_timer(frames).timeout
	process_mode = Node.PROCESS_MODE_INHERIT
	

func _physics_process(delta):
	$hurtbox.owner_player = self
	apply_gravity(delta)
	if not in_knockback and is_on_floor():
		velocity.x = move_toward(velocity.x, 0,friction * delta)
	move_and_slide()
	if hitstop_frames > 0:
		return
	
	match current_state:
		state.hitsun:
			pass


func apply_gravity(delta):
	if not is_on_floor(): 
		velocity.y += gravity * delta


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
	velocity.x = dir_x * (kb_x + bonus_x)
	
	# EJE Y
	if abs(diff.y) < 20:
		velocity.y = -((kb_y + bonus_y) * 0.5)
	else:
		velocity.y = -(kb_y + bonus_y)
func flash():
	$Sprite2D.material.set("shader_parameter/flash", 1.0)
	
	await get_tree().create_timer(0.05).timeout
	
	$Sprite2D.material.set("shader_parameter/flash", 0.0)

func die():
	queue_free()

func respawn():
	$Sprite2D.visible = false
	$AnimatedSprite2D.visible = true
	$AnimatedSprite2D.play("Death")
	velocity = Vector2.ZERO
	lifes -= 1
	gravity = 0
	$AudioStreamPlayer.play()
	print("YA DIED JAJAJJAJAAJJ")
	await get_tree().create_timer(1).timeout
	gravity = 5100
	global_position = Vector2( 0, 0)
	$Sprite2D.visible = true
	if lifes <= 0:
		die()
	
