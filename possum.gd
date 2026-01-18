extends AnimatedSprite2D
var critter_type = "possum"
const deadPossum = preload("res://dead_possum.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func activate(characterPosition: Vector2) -> void:
	var newNode = deadPossum.instantiate()
	GlobalVariables.currentLevel.add_child(newNode)
	newNode.global_position = characterPosition
