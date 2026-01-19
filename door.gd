extends StaticBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func trigger() -> void:
	$Sprite2D.texture = load("res://Assets/Sprites/tile520.png") 
	$CollisionShape2D.set_deferred("disabled", true)

func un_trigger() -> void:
	$Sprite2D.texture = load("res://Assets/Sprites/tile457.png") 
	$CollisionShape2D.set_deferred("disabled", false)
