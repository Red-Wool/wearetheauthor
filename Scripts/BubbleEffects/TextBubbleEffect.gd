class_name TextBubbleEffect extends BaseBubbleEffect

@export var font : FontFile

func _apply_effect(bubble : TextBubble):
	bubble.text_mesh.font = font
