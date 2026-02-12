extends Node3D


var look_sensitivity: float = 0.001


@onready var camera_3d: Camera3D = $Camera3D
@onready var root_node: Node3D = $"../.."


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	elif event.is_action_pressed("ui_cancel"):
		if Input.get_mouse_mode() == Input.MOUSE_MODE_VISIBLE:
			get_tree().quit()
		else:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
	if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		if event is InputEventMouseMotion:
			root_node.rotate_y(-event.relative.x * look_sensitivity)
			self.rotate_x(-event.relative.y * look_sensitivity)
			self.rotation.x = clamp(self.rotation.x, deg_to_rad(-90), deg_to_rad(90))
		
		if event.is_action_pressed("zoom_out"):
			camera_3d.position.z += 1.0
		
		if event.is_action_pressed("zoom_in"):
			camera_3d.position.z -= 1.0
