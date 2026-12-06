extends "res://Enemy.gd"

var aggro : bool = false
var player : Node3D = null

func _process(delta: float) -> void:
	if aggro == true:
		chase(player.global_position, delta)
func chase(player_position, delta):
	look_at(player_position)
	var direction = (player_position - position).normalized()
	velocity.x = direction.x * enemy_data.Speed
	velocity.z = direction.z * enemy_data.Speed
	move_and_slide()
	
	

func _on_detection_area_body_entered(body: Node3D) -> void:
	if body is Player:
		player = body
		aggro = true
