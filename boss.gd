extends CharacterBody2D
const SPEED = 40.0
const JUMP_VELOCITY = -400.0
var end : PackedScene = load("res://Ending.tscn")

func _ready() -> void:
	var rand = RandomNumberGenerator.new().randi_range(0,1)
	if Glober.combo < 10:
		rand = 0
	if rand == 0:
		position.x = get_viewport().get_camera_2d().get_screen_center_position().x + 1000
	else:
		$Sprite2D.flip_h = true
		position.x = get_viewport().get_camera_2d().get_screen_center_position().x - 1000
	print("pos")

func _physics_process(_delta: float) -> void:
	var player = get_parent().find_child("Playr")
	var direction = (player.global_position - global_position).normalized()
	velocity.x = direction.x * SPEED * (1.0 + Glober.combo/50.0) * (1.0 + Glober.bars/4.0)
	position.y = player.position.y
	move_and_slide()

func _on_area_2d_area_entered(area: Area2D) -> void:
	print(250 * (1.0 + Glober.bars / 4) - Glober.combo)
	if area.get_parent().name == "Playr":
		$Area2D.queue_free()
		if abs(area.get_parent().velocity.x) > 250 * (1.0 + Glober.bars / 4) - Glober.combo:
			Glober.bars -= 1.0
			print(Glober.bars)
			Glober.booscd = true
			await get_tree().create_timer(0.02).timeout
			if Glober.bars <= 0:
				print("lol")
				get_tree().change_scene_to_file("res://loader.tscn")
			else:
				queue_free()
		else:
			print("bruh")
			await get_tree().create_timer(0.02).timeout
			get_tree().change_scene_to_packed(end)
