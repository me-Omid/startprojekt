extends Control
var _is_paused:bool = false:
	set = set_paused
	


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		_is_paused = !_is_paused


func set_paused(value:bool) ->void:
	_is_paused = value
	get_tree().paused = _is_paused
	visible = _is_paused 


func _on_resume_button_pressed() -> void:
	_is_paused = false


func _on_settings_button_pressed() -> void:
	pass # Replace with function body.


func _on_quit_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Assets/Scenes/Menu/Main_Menu/main_menu.tscn")
	

func _on_texture_button_pressed() -> void:
	var tmpTex = %MuteButton.texture_normal
	%MuteButton.texture_normal = %MuteButton.texture_disabled
	%MuteButton.texture_disabled = tmpTex
	Global.mute = !Global.mute
	var bus_idx = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_mute(bus_idx, Global.mute)
