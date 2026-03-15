class_name AudioManager
extends AudioStreamPlayer

@export var sounds: Array[AudioStream]

func play_random():
	if sounds.is_empty():
		push_warning("Нет звуков")
		return
		
	randomize()
	
	pitch_scale = randf_range(0.3, 1.5)
	
	randomize()
		
	var id = randi_range(0, sounds.size()-1)
	stream = sounds[id]
	
	play()
