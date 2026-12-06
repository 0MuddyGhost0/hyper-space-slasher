class_name Player
extends CharacterBody3D

enum Movement_States {IDLE, WALKING, JUMPING, FALLING}
var movement_state : Movement_States = Movement_States.IDLE
var prev_movement_state : Movement_States

enum Stealth_States {STANDING, CROUCHING}
var stealth_state : Stealth_States = Stealth_States.STANDING
var prev_stealth_state

@export_category("movement")
@onready var coyote_timer: Timer = $coyote_timer
@onready var mult_timer : Timer = $mult_timer
@export var walk_speed : float = 5.0
@export var crouch_speed :  float = 3.0
var current_speed : float = walk_speed
@export var jump_velocity : float = 4.5
@export var gravity : float = 9.8
@export var coyote_time : float = 1.5
var is_extra_jump_used : bool = false
var speed_multiplier : float = 1.0:
	set(new_speed_mult):
		speed_multiplier = min(8, new_speed_mult)
		if speed_multiplier >= 1:
			mult_timer.start()
		
@export_category("camera")
@onready var head : Node3D = $Head
@export var mouse_sensitivity : float = 0.002
@onready var camera_3d: Camera3D = $Head/Camera3D

@export_category("Stealth")
@onready var col_check: RayCast3D = $Collision_checker
@export var col_stand : Node3D
@export var col_crouch : Node3D

@export_category("Weapons")
@export var weapon : Node3D

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	coyote_timer.wait_time = coyote_time
	
	

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse_sensitivity)
		head.rotate_x(-event.relative.y * mouse_sensitivity)
	head.rotation.x = clampf(head.rotation.x, -PI/2, PI/2)
	
	if Input.is_action_just_pressed("crouch"):
		if stealth_state == Stealth_States.STANDING:
			stealth_state = Stealth_States.CROUCHING
			current_speed = crouch_speed
			col_stand.disabled = true
			col_crouch.disabled = false
		elif col_check.is_colliding() == false:
			stealth_state = Stealth_States.STANDING
			current_speed = walk_speed
			col_stand.disabled = false
			col_crouch.disabled = true
	if Input.is_action_just_pressed("attack"):
		speed_multiplier += weapon.attack()
		
		


func _physics_process(delta: float) -> void:

	if Input.is_action_just_pressed("jump"):
		jump()

	fall(delta)

	walk()

	if is_on_floor():
		is_extra_jump_used = false
		if not Input.is_anything_pressed():
			prev_movement_state = movement_state
			movement_state = Movement_States.IDLE
	
	move_and_slide()


func walk() -> void:
	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	if input_dir != Vector2.ZERO:
		velocity.x = direction.x * current_speed * speed_multiplier
		velocity.z = direction.z * current_speed * speed_multiplier
		camera_3d.fov = move_toward(camera_3d.fov, clampf(camera_3d.fov, 75.0 * speed_multiplier * 0.5, 130), 1.0)

	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)
		camera_3d.fov = move_toward(camera_3d.fov, 75.0, 1.0)
		
		
	if movement_state != Movement_States.JUMPING:
		if direction and is_on_floor():
			prev_movement_state = movement_state
			movement_state = Movement_States.WALKING

func jump() -> void:
	if is_on_floor() or not coyote_timer.is_stopped():
		velocity.y = jump_velocity
		coyote_timer.stop()
		prev_movement_state = movement_state
		movement_state = Movement_States.JUMPING
	elif is_extra_jump_used == false:
		is_extra_jump_used = true
		velocity.y = jump_velocity
		coyote_timer.stop()
		prev_movement_state = movement_state
		movement_state = Movement_States.JUMPING

func fall(delta) -> void:
		if not is_on_floor():
			velocity += get_gravity() * delta
			if movement_state == Movement_States.WALKING or movement_state == Movement_States.IDLE:
				coyote_timer.start()
				prev_movement_state = movement_state
				movement_state = Movement_States.FALLING
			elif  velocity.y <= 0:
				prev_movement_state = movement_state
				movement_state = Movement_States.FALLING

func _on_mult_timer_timeout() -> void:
	speed_multiplier = 1
