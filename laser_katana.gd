class_name Weapon
extends Node3D
@export var weapon_data : Weapon_Data
@onready var area_3d: Area3D = $Area3D

var target : Node3D = null

func _ready() -> void:
	pass

func attack():
	var bonus : float = 0.0
	var targets : Array = area_3d.get_overlapping_bodies()
	if targets != null:
		for i in targets:
			if i is Enemy:
				i.health -= weapon_data.Damage
				bonus += weapon_data.weapon_bonus		
			else:
				pass
	return bonus
