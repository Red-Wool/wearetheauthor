class_name AddPassBubbleEffect extends BaseBubbleEffect

@export var material : ShaderMaterial

func _apply_effect(bubble : TextBubble):
	var search_material = bubble.bubble_mesh.material
	
	while search_material != null:
		search_material = search_material.next_pass
	
	search_material.next_pass = material
