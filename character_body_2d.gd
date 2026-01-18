extends CharacterBody2D

const tile_size: Vector2 = Vector2(16, 16)
var sprite_node_pos_tween: Tween
var possum = preload("res://possum.tscn")
var pidgeon = preload("res://pidgeon.tscn")
var last_move: String
var instance


@onready var stack = []
@onready var base_node = get_node("Shadow")


func _ready() -> void:
	var firstGuy = get_parent().startingCritter
	add_guy(firstGuy)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_up") and !$up.is_colliding():
		_move(Vector2(0,-1))
		last_move = "up"
	if Input.is_action_just_pressed("ui_down") and !$down.is_colliding():
		_move(Vector2(0,1))
		last_move = "down"
	if Input.is_action_just_pressed("ui_left") and !$left.is_colliding():
		_move(Vector2(-1,0))
		last_move = "left"
	if Input.is_action_just_pressed("ui_right") and !$right.is_colliding():
		_move(Vector2(1,0))
		last_move = "right"
		
#		trigger bottommost critter on space
	if Input.is_action_just_pressed("activate_critter"):
		activate_bottom_guy(stack[0])

func _move(dir: Vector2):
	global_position += dir * tile_size
	$Shadow.global_position -= dir * tile_size

	if sprite_node_pos_tween:
		sprite_node_pos_tween.kill()
	sprite_node_pos_tween = create_tween()
	sprite_node_pos_tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	sprite_node_pos_tween.tween_property($Shadow, "global_position", global_position, 0.1).set_trans(Tween.TRANS_SINE)
	

func add_guy(guy_type: String) -> void:
	
	if stack.size() < GlobalVariables.max_stack:
		match guy_type:
			"red":
				instance = possum.instantiate()
			"pidgeon":
				instance = pidgeon.instantiate()
		stack.append(instance)	
		instance.offset.y = -12 * (stack.size() -1)
		base_node.add_child(instance)
		

func kill_stack() -> void:
	print("ya dead")
	self.queue_free()

func repeat_move():
	if last_move == "up" and !$up.is_colliding():
		_move(Vector2(0,-1))
		last_move = "up"
	if last_move == "down" and !$down.is_colliding():
		_move(Vector2(0,1))
		last_move = "down"
	if last_move == "left" and !$left.is_colliding():
		_move(Vector2(-1,0))
		last_move = "left"
	if last_move == "right" and !$right.is_colliding():
		_move(Vector2(1,0))
		last_move = "right"
		
func remove_bottom_guy() -> void:
	if stack.size() == 1:
		kill_stack()
	else:		
		base_node.get_children()[0].queue_free()
		var new_children = base_node.get_children()
		stack.pop_front();
		for i in new_children.size():
			new_children[i].offset.y = -12 * (i -1)

func activate_bottom_guy(guy):
	guy.activate(self.global_position)
	remove_bottom_guy()
