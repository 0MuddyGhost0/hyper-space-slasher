class_name Enemy
extends CharacterBody3D

@export var enemy_data : Enemy_Data


@onready var health := enemy_data.Health:
	set(new_health):
		health = max(0, new_health)
		if health == 0:
			queue_free()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
