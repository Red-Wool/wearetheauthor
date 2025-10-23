class_name MovingObject extends RigidBody3D

@onready var visual : Node3D = $Visual
@onready var model : MeshInstance3D = $Visual/fish

func _ready():
	linear_velocity = Vector3(randf_range(-.4,.4), randf_range(0.1,.3), randf_range(-.4,.4))
	angular_velocity = Vector3(randf_range(-.5,.5), randf_range(-.5,.5), randf_range(-.5,.5))
	visual.scale = Vector3.ZERO
	get_tree().create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC).tween_property(visual,"scale", Vector3.ONE, 2.)

func _apply_lut(lut : LUTBubbleEffect):
	model.material_override.set_shader_parameter("useLUT", true)
	model.material_override.set_shader_parameter("lut", lut.bubble_lut)

func _physics_process(delta):
	linear_velocity.y += .1 * delta
	#move_and_collide(velocity * delta)
