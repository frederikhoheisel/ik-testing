extends Marker3D


@export var parent: Node3D
@export var debug: bool = false


var step_length: float = 0.4
var step_duration: float = 0.08
var og_pos: Vector3
var prev_pos: Vector3 = Vector3.ZERO
var tween: Tween


@onready var debug_target: MeshInstance3D = $DebugTarget


func _ready() -> void:
	og_pos = self.position


func _physics_process(_delta: float) -> void:
	#printt("parent: ", parent.global_position, "self: ", self.global_position)
	
	var pos: Vector3 = self.global_position
	var parent_pos: Vector3 = parent.global_position
	var parent_transform: Transform3D = parent.global_transform
	
	var cur_wish_pos: Vector3 = (parent_transform * Transform3D(Basis.IDENTITY, og_pos)).origin
	
	debug_target.global_position = cur_wish_pos
	#debug_print(["cur_wish_pos: ", cur_wish_pos, "parent.global_position: ", parent.global_position])
	
	var dir: Vector3 = pos - cur_wish_pos
	
	if dir.length() > step_length:
		var target_pos: Vector3 = cur_wish_pos + parent.velocity.normalized() * step_length
		
		if tween:
			tween.kill()
		tween = get_tree().create_tween()
		tween.set_parallel(true)
		
		tween.tween_property(self, "global_position", target_pos, step_duration)\
				.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD)
		tween.tween_property(self, "position", Vector3(0.0, 0.2, 0.0), step_duration / 2.0)\
				.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD)
		tween.tween_property(self, "position", Vector3(0.0, 0.0, 0.0), step_duration / 2.0)\
				.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD).set_delay(step_duration / 2.0)
		#self.global_position = cur_wish_pos - dir * 0.8


func debug_print(text: Array) -> void:
	if debug:
		printt(text)
