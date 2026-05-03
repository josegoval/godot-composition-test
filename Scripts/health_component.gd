class_name HealthComponent extends Node

@export var max_health:int = 10
@export var health := max_health

signal health_updated_signal(health: int)
signal dead_signal

func _ready() -> void:
	if health <= 0:
		health = max_health


func _process(delta: float) -> void:
	pass

func heal(amount: int) -> void:
	if health >= max_health: return
	health = min(health + amount, max_health)
	_emit()
	#print("Healed %s | Current Health %s" % [amount, health])
	
func hurt(amount: int) -> void:
	if health <= 0: return
	health = max(health - amount, 0)
	_emit()
	#print("Hurt %s | Current Health %s" % [amount, health])
	
func _emit() -> void:
	health_updated_signal.emit(health)
	if health <= 0: dead_signal.emit()
