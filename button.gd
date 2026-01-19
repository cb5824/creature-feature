extends Area2D
@export var connected_item: Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: CharacterBody2D) -> void:
	connected_item.trigger();

func _on_body_exited(body: CharacterBody2D) -> void:
	var current_collisions = get_overlapping_areas()
	if current_collisions.size() == 0:
		connected_item.un_trigger();
