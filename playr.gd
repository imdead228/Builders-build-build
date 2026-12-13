extends CharacterBody2D
const SPEED = 250.0
const JUMP_VELOCITY = -400.0
var speed := 1.0
var machs := 0
var staters := "none"
var cools := false
var moment := "none"
var uhh := false
var maxspeed := 3.0
var combos := 1.0

func _physics_process(delta: float) -> void:
	if Glober.crashout == false:
		if uhh == true:
			uhh = false
			$pan.visible = false
			$Sprite2D.visible = true
			velocity.x = move_toward(velocity.x, 0, SPEED)
		$AudioStreamPlayer2D.pitch_scale = speed + 1
		$Control/Sprite2D.rotate(0.01)
		if not is_on_floor():
			$AudioStreamPlayer2D.stop()
			$Sprite2D2.visible = true
			$Sprite2D.visible = false
			velocity += get_gravity() * delta
		else:
			$Sprite2D2.visible = false
			$Sprite2D.visible = true
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY
		if Input.is_action_pressed("run") and is_on_floor():
			staters = "run"
			if speed < maxspeed:
				randomkid()
			elif speed >= maxspeed:
				moment = "none"
				speed = maxspeed
		elif Input.is_action_pressed("run") == false:
			if speed > 1.0 and staters == "run":
				decreasekid()
				if speed > 1.3 and speed < 1.4:
					staters = "walk"
		if staters == "grab":
			decreasekid()
			if speed < 1.2:
				staters = "walk"
		var direction := Input.get_axis("ui_left", "ui_right")
		if direction:
			if is_on_floor() and $AudioStreamPlayer2D.playing == false:
				$AudioStreamPlayer2D.play()
			if direction == -1.0:
				$Sprite2D.flip_h = true
				$Sprite2D2.flip_h = true
				$pan.flip_h = true
				$pan.position = Vector2(-64.0,0.0)
			else:
				$Sprite2D.flip_h = false
				$Sprite2D2.flip_h = false
				$pan.flip_h = false
				$pan.position = Vector2(72.0,0.0)
			if staters == "grab" or moment == "grab":
				$Sprite2D.play("grab")
				$Sprite2D.speed_scale = speed + 1.0
			else:
				$Sprite2D.play("default")
				$Sprite2D.speed_scale = speed
			velocity.x = direction * SPEED * speed * (combos + (Glober.combo/50.0))
			if speed < 1.2 and staters == "walk":
				randomkid()
			elif speed < 2.2 and moment == "grab":
				moment = "none"
			#print(speed)
			#print(Glober.combo/10.0)
			#print(velocity.x)
		else:
			$AudioStreamPlayer2D.stop()
			$Sprite2D.play("default")
			$Sprite2D.stop()
			staters = "walk"
			moment = "none"
			velocity.x = move_toward(velocity.x, 0, SPEED)
			speed = 1.0
		#print(staters)
		if Glober.middle == false and Glober.bosstime == true or Glober.middle == true and Glober.bosstime == false:
			move_and_slide()
	else:
		velocity.x = 0
		speed = 1.0
		staters = "walk"
		$Sprite2D.visible = false
		$Sprite2D2.visible = false
		$pan.visible = true
		uhh = true
		velocity.x = move_toward(velocity.x, 0, SPEED)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("attac"):
		staters = "grab"
		Glober.crashout = false
		moment = "grab"
		speed = 3.0
	elif event.is_action_pressed("ui_down") and not is_on_floor():
		staters = "down"
		if velocity.x > 1000:
			velocity.y = velocity.x
		else:
			velocity.y = 1000

func randomkid():
	cools = true
	await get_tree().create_timer(0.1).timeout
	speed += 0.05
	cools = false

func decreasekid():
	await get_tree().create_timer(0.1).timeout
	speed -= 0.05
