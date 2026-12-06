class_name Enemy_Data
extends Resource

@export var Health : int
@export var Speed : float
@export var Damage : int
@export var Aggro_Range : int
@export_enum("Grounded", "Floating") var Movement_Type
@export_node_path("Area3D") var Hitbox
