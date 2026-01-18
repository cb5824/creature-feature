extends Node

var max_stack = 10
var currentLevel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	currentLevel = get_node("/root/Game/level")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
