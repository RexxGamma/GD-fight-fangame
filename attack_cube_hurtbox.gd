extends Area2D
class_name cube_hurtbox
@export var max_health:int = 30
@export var current_health:int = 0
func receive_damage(value:int):
	receive_heal(value)
	print("SOMETHING RECEIVED DAMAGE,LIFE IS: ", current_health) 


func heal(value:int):
	receive_heal(-value) 

func receive_heal(value):
	current_health += value
	current_health = clamp(current_health, 0, max_health)
	
	#i will change this,a system like smash
	if current_health <= 0:
		dead()
#i'll change ts too
func dead():
	emit_signal("On_dead")
	get_parent().queue_free()
