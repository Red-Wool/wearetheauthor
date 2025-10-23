class_name EffectCatalog extends Resource

@export var add_effect_chance : float = .15
@export var max_effects : int = 4

@export var listings : Array[EffectList]

func _choose(audio : AudioStreamPlayer2D) -> BaseBubbleEffect:
	return listings[randi_range(0, listings.size()-1)]._choose_effect(audio)
