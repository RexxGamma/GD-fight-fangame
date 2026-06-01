extends Sprite2D

var ghost_timer: float = 0.0
@export var ghost_interval: float = 0.03

func _process(delta: float) -> void:
	ghost_timer += delta
	if ghost_timer >= ghost_interval:
		ghost_timer = 0.0
		var current_scene = get_tree().current_scene
		
		if not current_scene:
			return

		# 1. Probar si la escena principal tiene el método directamente
		if current_scene.has_method("spawn_ghost"):
			current_scene.spawn_ghost(self)
			return
		
		# 2. Buscar al jugador recorriendo los hijos de la escena sin importar su nombre
		for child in current_scene.get_children():
			if child is CharacterBody2D and child.has_method("spawn_ghost"):
				child.spawn_ghost(self)
				return # Salimos del ciclo apenas lo encuentre
