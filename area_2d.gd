extends Area2D

var tung := false

func _on_area_entered(area: Area2D) -> void:
	$AnimatedSprite2D.stop()
	$AnimatedSprite2D.play("default")
	$AudioStreamPlayer2D2.play()
	_bouncy(area)

func _on_area_2d_2_area_entered(area: Area2D) -> void:
	$"../Area2D2/AnimatedSprite2D".stop()
	$"../Area2D2/AnimatedSprite2D".play("default")
	$"../Area2D2/AudioStreamPlayer2D".play()
	_bouncy(area)

func _bouncy(area: Area2D)->void:
	$AnimatedSprite2D.stop()
	$AnimatedSprite2D.play("default")
	if area.get_parent().get_class() == "CharacterBody2D":
		area.get_parent().velocity.y = -1200.0

func _on_area_2d_3_area_entered(area: Area2D) -> void:
	$"../Area2D3/AnimatedSprite2D".stop()
	$"../Area2D3/AnimatedSprite2D".play()
	$"../Area2D3/AudioStreamPlayer2D".play()
	_bouncy(area)

func _on_area_2d_5_area_entered(_area: Area2D) -> void:
	if tung == false:
		tung = true
		var rand = RandomNumberGenerator.new().randf_range(1.0,2.0)
		$"../explode".pitch_scale = rand
		await get_tree().create_timer(0.2).timeout
		$"../explode".play()
		$"../Sprite2D7".visible = true
		await get_tree().create_timer(0.2).timeout
		$"../Sprite2D7".scale = Vector2(0.65,0.65)
		$"../Sprite2D6".visible = false
		$"../bosscut".visible = true
		await get_tree().create_timer(0.1).timeout
		$"../Sprite2D7".scale = Vector2(0.3,0.3)
		await get_tree().create_timer(0.1).timeout
		$"../Sprite2D7".visible = false
		await get_tree().create_timer(0.3).timeout
		$"../AudioStreamPlayer2D".play()
		$"../bosscut".flip_h = true
		$"../bosscut".play("default")
		while $"../bosscut".position.x < 5120:
			$"../bosscut".position.x += 25.0
			await get_tree().create_timer(0.1).timeout
		$"../AudioStreamPlayer2D".stop()
		Glober.bosstime = true
