class_name GameManager extends Node2D

@export var spawn_node : Node

@export var effect_catalog : EffectCatalog
@export var effect_dictionary : Dictionary


@onready var audio_manager : AudioManager = %AudioManager

@onready var player_input : LineEdit = $PlayerInput
@onready var text_bubble_prefab : PackedScene = preload("res://text_bubble.tscn")

var all_text : String = ""
var object_save : Array[MovingObject]


func _process(delta):
	if Input.is_action_just_pressed("add_bubble"):
		var new_bubble : TextBubble = text_bubble_prefab.instantiate()
		spawn_node.add_child(new_bubble)
		new_bubble.game_manager = self
		
		var t : String = player_input.text.strip_edges()
		
		new_bubble._spawn(t)
		all_text += t + " "
		player_input.text = ""
		audio_manager._spawn_bubble_play_sfx()
		object_save.clear()
		_check_effect(t.to_lower(), new_bubble)
		_add_effect(new_bubble)

func _check_effect(input : String, bubble : TextBubble):
	print(input)
	var lut : LUTBubbleEffect = null
	for key : String in effect_dictionary.keys():
		if key in input:
			if effect_dictionary[key] is LUTBubbleEffect:
				lut = effect_dictionary[key]
			effect_dictionary[key]._apply_effect(bubble)
	
	if is_instance_valid(lut):
		for o in object_save:
			o._apply_lut(lut)
	
	#if effect_dictionary.has(input):
	#	effect_dictionary[input]._apply_effect(bubble)


func _added_object(obj : MovingObject):
	object_save.append(obj)

func _add_effect(bubble : TextBubble):
	object_save.clear()
	var lut : LUTBubbleEffect = null
	
	for i in range(effect_catalog.max_effects):
		if randf() < effect_catalog.add_effect_chance:
			var effect : BaseBubbleEffect
			effect = effect_catalog._choose(audio_manager.spare_audio_players[i])
			if effect is LUTBubbleEffect:
				lut = effect
			effect._apply_effect(bubble)
		else:
			break
	
	if is_instance_valid(lut):
		for o in object_save:
			o._apply_lut(lut)
