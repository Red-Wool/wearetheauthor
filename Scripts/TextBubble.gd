@tool
class_name TextBubble extends RigidBody3D

@onready var collision : CapsuleShape3D = $Collision.shape
@onready var visual : Node3D = $Visual
@onready var bubble_mesh : CapsuleMesh = $Visual/Bubble.mesh
@onready var text_mesh : TextMesh = $Visual/Text.mesh

var game_manager : GameManager

@export var gravity : float

var velocity : Vector3
var torque : Vector3
var torque_increase : float

var lifetime : float

@export var text_string : String:
	set(new_text):
		text_string = new_text
		if Engine.is_editor_hint():
			text_mesh.text = new_text
			bubble_mesh.height = .4 + new_text.length() * .1

func _spawn(new_text : String):
	text_string = new_text
	text_mesh.text = new_text
	bubble_mesh.height = .4 + new_text.length() * .1
	collision.height = bubble_mesh.height * .8
	
	velocity = Vector3(randf_range(-.4,.4), randf_range(0.1,.3), randf_range(-.4,.4))
	torque = Vector3(randf_range(-.5,.5), randf_range(-.5,.5), randf_range(-.5,.5))
	
	linear_velocity = velocity
	angular_velocity = torque
	
	var random = randf_range(-100,100)
	
	#bubble_mesh.material.set_shader_parameter("random", random)
	#text_mesh.material.set_shader_parameter("random", random)
	
	lifetime = randf_range(10, 15)
	
	visual.scale = Vector3.ZERO
	get_tree().create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC).tween_property(visual,"scale", Vector3.ONE, 2.)

func _process(delta):
	if Engine.is_editor_hint():
		return 
	#rotate_x(torque.x * delta * (1. + torque_increase))# += torque * delta * (1. + torque_increase)
	#rotate_y(torque.y * delta * (1. + torque_increase))
	#rotate_z(torque.z * delta * (1. + torque_increase))
	
	#torque_increase += delta * .1
	
	#torque *= 1. + delta * .2
	
	lifetime -= delta
	if lifetime < 0:
		queue_free()

func _physics_process(delta):
	if Engine.is_editor_hint():
		return 
	
	linear_velocity.y += gravity * delta
	#move_and_collide(velocity * delta)
	
	torque_increase += delta * .1
	apply_torque(torque.normalized() * .01 * delta)
