class_name Player extends CharacterBody3D

@onready var input_component: InputComponent = %InputComponent
@onready var movement_component: MovementComponent = %MovementComponent
@onready var health_component: HealthComponent = %HealthComponent

func _ready() -> void:
	health_component.health_updated_signal.connect(_on_health_updated)
	health_component.dead_signal.connect(_on_dead)

func _physics_process(delta: float) -> void:
	input_component.update()
	movement_component.direction = input_component.move_direction
	movement_component.wants_to_jump = input_component.is_pressing_jump
	movement_component.tick(delta)
	if (input_component.is_pressing_hurt): health_component.hurt(2)
	if (input_component.is_pressing_heal): health_component.heal(2)
	
func _on_health_updated(amount: int) -> void:
	print("Player health updated to ", amount)
	
func _on_dead() -> void:
	print("Player is dead")
