extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: CharacterBody2D) -> void:
#	check if lowest on stack is pidgeon
	if body.stack[0].critter_type == "pidgeon":
		print("hi")
		body.remove_bottom_guy()
		body.repeat_move();
	else: 
#	if so, move one more tile and remove pidgeon
#   else kill player 
		body.kill_stack()
