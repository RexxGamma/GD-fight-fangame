extends Area2D
var damage = 7
var launched_by : Node = null 
var grav = 1600
var velocity = Vector2.ZERO
var speed_x = 250
var directton = -1

func _ready() -> void:
	area_entered.connect(hit)
	body_entered.connect(touch_floor)
	print("DIR:", directton)
	velocity.x = speed_x * directton
	print("VEL:", velocity.x)

func _physics_process(delta: float):
	velocity.y += grav * delta
	global_position += velocity * delta
	

func hit(area):
	if area is hurtbox:
		if area.get_parent() == launched_by:
			return
		if area.owner == owner:
			return
		area.receive_damage(damage)
		area.get_parent().apply_knockback(global_position, -10, 450)
		hitstop(0.025, 0.8)
	

func hitstop(timescale, duration):
	Engine.time_scale = timescale
	await get_tree().create_timer(duration * timescale).timeout
	Engine.time_scale = 1

func touch_floor(body):
	set_physics_process(false)
	velocity = Vector2.ZERO
	
	await get_tree().create_timer(0.3).timeout
	queue_free()
