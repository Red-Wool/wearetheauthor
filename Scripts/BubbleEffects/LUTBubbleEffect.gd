class_name LUTBubbleEffect extends BaseBubbleEffect

@export var bubble_lut : Texture3D
@export var text_lut : Texture3D

func _apply_effect(bubble : TextBubble):
	bubble.bubble_mesh.material.set_shader_parameter("useLUT", true)
	bubble.bubble_mesh.material.set_shader_parameter("lut", bubble_lut)
	bubble.text_mesh.material.set_shader_parameter("useLUT", true)
	bubble.text_mesh.material.set_shader_parameter("lut", text_lut)
