extends CharacterBody2D
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var tung := false
var direction = 1.0
var enem := ""
var player
var ll := false
var han := false

func _ready() -> void:
	Glober.actualenam += 1
	var rand := RandomNumberGenerator.new().randi_range(1,2)
	if Glober.ratcheck < 3 and Glober.combo < 4:
		rand = 1
	if rand == 1:
		$Sprite2D.visible = true
		enem = "rat"
		$Bro3/CollisionShape2D.set_deferred("disabled",true)
		Glober.ratcheck += 1
	elif rand == 2:
		$hans.visible = true
		enem = "hans"

func _physics_process(delta: float) -> void:
	if tung == false:
		player = get_parent().find_child("Playr")
		if not is_on_floor():
			velocity += get_gravity() * delta
			if enem == "hans":
				move_and_slide()
		if not $AudioStreamPlayer2D3.playing:
			var randd = RandomNumberGenerator.new().randf_range(1.0,1.5)
			$AudioStreamPlayer2D3.pitch_scale = randd
			$AudioStreamPlayer2D3.play()
		direction = (player.global_position - global_position).normalized()
		if enem == "hans":
			direction.x = direction.x * 2 * (1.0 + Glober.combo / 100.0)
		if direction:
			if player.global_position.x >= position.x:
				$Sprite2D.flip_h = true
				$hans.flip_h = true
				$hans.rotation_degrees = -10.0
			else:
				$Sprite2D.flip_h = false
				$hans.flip_h = false
				$hans.rotation_degrees = 10.0
			$Sprite2D.play("default")
			velocity.x = direction.x * SPEED
		else:
			$Sprite2D.stop()
			#velocity.x = move_toward(velocity.x, 0, SPEED)
		if enem == "rat" or han == true:
			$hans.play("run")
			move_and_slide()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Playr":
		if abs(body.velocity.x) > 700 and enem == "rat":
			if Glober.ratcheck > 0:
				Glober.ratcheck -= 1
			_death(body)
		elif abs(body.velocity.x) > 800 and enem == "hans" or Glober.scores >= Glober.scorereq and enem == "hans":
			_death(body)
		else:
			Glober.scores -= 150 * (1.0 + Glober.combo / 100.0 * Glober.bars)

func _death(body:Node2D):
	$Area2D.queue_free()
	$hans.visible = false
	$Bro3.queue_free()
	var rand = RandomNumberGenerator.new().randf_range(1.0,2.0)
	$"../explode".pitch_scale = rand
	$"../explode".play()
	Glober.combotime = 3
	Glober.crashout = false
	if Glober.actualenam > 0:
		Glober.actualenam -= 1
	Glober.combo += 1
	Glober.scores += abs(body.velocity.x) * (1.0*Glober.combo / 100.0*Glober.bars/2.0)
	tung = true
	$Sprite2D.visible = false
	$Sprite2D2.visible = true
	$"../Combo".start()
	await get_tree().create_timer(0.2).timeout
	$Sprite2D2.scale = Vector2(0.3,0.3)
	await get_tree().create_timer(0.1).timeout
	$Sprite2D2.scale = Vector2(0.15,0.15)
	await get_tree().create_timer(0.1).timeout
	queue_free()

func _on_bro_3_body_entered(body: Node2D) -> void:
	ll = false
	if body.name == "Playr" and enem == "hans" and ll == false:
		ll = true
		han = true
		$hans.play("default")

func _on_bro_3_body_exited(body: Node2D) -> void:
	ll = false
	if body.name == "Playr" and enem == "hans" and ll == false:
		ll = true
		han = false
		$hans.play("default")
		$hans.stop()
	pass # Replace with function body.
