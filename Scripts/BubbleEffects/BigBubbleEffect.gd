class_name BigBubbleEffect extends BaseBubbleEffect

@export var size_increase = .1

func _apply_effect(bubble : TextBubble):
	bubble.bubble_mesh.radius += size_increase
