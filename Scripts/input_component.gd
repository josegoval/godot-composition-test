class_name InputComponent extends Node


var move_direction: Vector2 = Vector2.ZERO
var is_pressing_jump := false
var is_pressing_hurt := false
var is_pressing_heal := false

func update() -> void:
	move_direction = Input.get_vector("move_left","move_right","move_down","move_up")
	is_pressing_jump = Input.is_action_just_pressed("jump")
	#print("move_direction %v | IsPressingJump %s" % [move_direction, is_pressing_jump])
	is_pressing_hurt = Input.is_action_just_pressed("hurt")
	is_pressing_heal = Input.is_action_just_pressed("heal")
	
	
