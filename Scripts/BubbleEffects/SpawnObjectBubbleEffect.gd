class_name SpawnObjectBubbleEffect extends BaseBubbleEffect

@export var spawn_prefab : PackedScene

func _apply_effect(bubble : TextBubble):
	var spawned_object = spawn_prefab.instantiate()
	bubble.add_sibling(spawned_object)
	spawned_object.global_position = bubble.global_position + Vector3.FORWARD * .5
	
	bubble.game_manager._added_object(spawned_object)
	
	await bubble.tree_exiting
	
	spawned_object.queue_free()
