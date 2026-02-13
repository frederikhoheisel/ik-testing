extends CharacterBody3D


const SPEED = 2.0
const JUMP_VELOCITY = 4.5


@onready var maintenance_drone: Node3D = $RootNode/MaintenanceDrone


func _process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()
	if direction:
		self.velocity.x = direction.x * SPEED
		self.velocity.z = direction.z * SPEED
	else:
		self.velocity.x = move_toward(velocity.x, 0, SPEED)
		self.velocity.z = move_toward(velocity.z, 0, SPEED)
	
	#lerp(maintenance_drone.rotation, self.velocity * 0.1, delta)
	#maintenance_drone.global_rotation = self.velocity * 0.1 + Vector3(-PI / 2.0, 0.0, 0.0)
	
	move_and_slide()
