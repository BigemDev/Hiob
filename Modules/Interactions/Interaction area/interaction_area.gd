extends Area2D
class_name InteractionArea

@export var action_name: String = "interact"

var interact: Callable = func():
	pass

## this is to fix idk what is wrong
func _on_body_entered(body: CollisionShape2D) -> void:
	print("Debug on body entered")
	var manager = get_tree().get_first_node_in_group("InteractionManager")
	if manager:
		manager.register_area(self)


func _on_body_exited(body: CollisionShape2D) -> void:
	print("Debug on body exited")
	var manager = get_tree().get_first_node_in_group("InteractionManager")
	if manager:
		manager.unregister_area(self)
