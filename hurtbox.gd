extends Area2D
class_name hurtbox
var max_health:int = 999
var current_health:int = 0
var owner_player = null

func receive_damage(value:int):
	receive_heal(value)
	print(owner ," RECEIVED DAMAGE,LIFE IS: ", current_health) 
	
	if owner_player and owner_player.has_method("check_phase_change"):
		owner_player.check_phase_change(current_health)
	
	


func heal(value:int):
	receive_heal(-value) 

func receive_heal(value):
	owner.current_state = owner.state.hitsun
	current_health += value
	current_health = clamp(current_health, 0, max_health)
	
