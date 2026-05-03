class_name MovementComponent extends Node

@export var body: CharacterBody3D
@export var model: Node3D
@export var speed := 8.0
@export var jump_velocity := 12.0
@export var gravity_multiplier := 3.0

var direction := Vector2.ZERO
var wants_to_jump := false

func tick(delta: float) -> void:
	if !body: return
	
	body.velocity.x = direction.x * speed
	body.velocity.z = -direction.y * speed
	
	if !body.is_on_floor():
		body.velocity += body.get_gravity() * delta * gravity_multiplier
		
	if wants_to_jump && body.is_on_floor():
		body.velocity.y = jump_velocity
	wants_to_jump = false
		
	body.move_and_slide()
	
	if model and body.velocity.length_squared() > 0.001:
		var look_direction = Vector3(-body.velocity.x, 0, -body.velocity.z).normalized()
		model.look_at(model.global_position + look_direction, Vector3.UP)
		
	
	
	
