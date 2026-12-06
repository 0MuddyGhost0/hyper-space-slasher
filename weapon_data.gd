class_name Weapon_Data
extends Resource

@export var Damage : int = 35
@export_node_path("Area3D") var Hitbox
@export_node_path("AnimationPlayer") var Animation_Player
@export_enum("None", "Burn", "Explode") var Effect 
@export var weapon_bonus : float = 0.5
