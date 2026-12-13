extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AudioStreamPlayer.play()
	await get_tree().create_timer(1).timeout
	$AudioStreamPlayer.stop()
	$Sprite2D2.visible = true
	await get_tree().create_timer(1).timeout
	$Sprite2D.visible = false
	$Sprite2D2.visible = false
	await get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file("res://control.tscn")
