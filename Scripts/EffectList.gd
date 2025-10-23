class_name EffectList extends Resource

@export var rare_chance : float = .05

@export var common_effect : Array[BaseBubbleEffect]
@export var rare_effect : Array[BaseBubbleEffect]

@export var common_sfx : AudioStream
@export var rare_sfx : AudioStream

func _choose_effect(audio : AudioStreamPlayer2D) -> BaseBubbleEffect:
	var effect : BaseBubbleEffect
	if rare_chance > randf():
		effect = rare_effect[randi_range(0, rare_effect.size()-1)]
		audio.stream = rare_sfx
		audio.play()
	else:
		effect = common_effect[randi_range(0, common_effect.size()-1)]
		audio.stream = common_sfx
		audio.play()
	
	return effect
