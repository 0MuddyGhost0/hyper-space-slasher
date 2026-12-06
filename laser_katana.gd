class_name Weapon
extends Node3D
@export var weapon_data : Weapon_Preset

var target : Node3D = null

func _ready() -> void:
	pass

func attack() -> void:
	var target : Node3D = weapon_data.Hitbox.get_overlapping_bodies()
	if target is Enemy:
		target.health -= weapon_data.Damage
		
