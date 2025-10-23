class_name AudioManager extends Node2D

@onready var music : AudioStreamPlayer2D

@export var spare_audio_players : Array[AudioStreamPlayer2D]

@export var spawn_bubble_sfx : Array[AudioStreamPlayer2D]

func _spawn_bubble_play_sfx():
	spawn_bubble_sfx[randi_range(0, spawn_bubble_sfx.size()-1)].play()
