extends Control

func _on_button_pressed() -> void:
	$AudioStreamPlayer3.play()
	await get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file("res://cutscene.tscn")
	pass # Replace with function body.
