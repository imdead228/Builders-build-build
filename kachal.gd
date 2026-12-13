extends Area2D
var tung := true
var direction = 1.0
var player
var side
var actside := "null"

func _ready() -> void:
	Glober.actualenam += 1
	$secret2.visible = true
	var markers = get_parent().get_parent().find_child("friendmarker").get_children()
	var kl = get_parent().get_children()
	var ran = RandomNumberGenerator.new().randi_range(0,4)
	for i in range(len(markers)):
		if i == ran:
			position = markers[i].position
			for j in kl:
				if position == j.position and j != self:
					if Glober.actualenam > 0:
						Glober.actualenam -= 1
					queue_free()
	await get_tree().create_timer(1).timeout
	tung = false
	Glober.crashout = false
	$secret2.texture = load("res://iimages/enem1.png")
	if player.global_position.x >= position.x:
		$secret2.flip_h = false
		side = "right"
	else:
		$secret2.flip_h = true
		side = "left"

func _physics_process(_delta: float) -> void:
	player = get_parent().get_parent().find_child("Playr")
	if tung == false:
		if Glober.scores >= Glober.scorereq or Glober.ratcheck < 3 and Glober.combo <= 3:
			if Glober.actualenam > 0:
				Glober.actualenam -= 1
			queue_free()

func _kill():
	if Glober.combo > 0:
		Glober.scores -= 200 * (1.0 + Glober.combo / 100.0 * Glober.bars)
	else:
		Glober.scores -= 1000
	$AudioStreamPlayer2D2.play()
	Glober.crashout = true
	side = "none"
	await get_tree().create_timer(0.5).timeout
	Glober.crashout = false

func _on_bro_2_body_entered(body: Node2D) -> void:
	if body.name == "Playr" and actside != "left":
		actside = "right"
	if side == "right" and body.name == "Playr":
		if abs(body.velocity.x) < 2000 and actside == "right":
			_kill()

func _on_bro_body_entered(body: Node2D) -> void:
	if body.name == "Playr" and actside != "right":
		actside = "left"
	if side == "left" and body.name == "Playr":
		if actside != "right":
			actside = "left"
		if abs(body.velocity.x) < 2000 and actside == "left":
			_kill()

func _death(body:Node2D):
	$CollisionShape2D.set_deferred("disable_mode",true)
	$Bro.set_deferred("monitoring",false)
	$Bro2.set_deferred("monitoring",false)
	var rand = RandomNumberGenerator.new().randf_range(1.0,2.0)
	get_parent().get_parent().find_child("explode").pitch_scale = rand
	get_parent().get_parent().find_child("explode").play()
	Glober.combotime = 3
	Glober.crashout = false
	if Glober.actualenam > 0:
		Glober.actualenam -= 1
	Glober.combo += 1
	Glober.scores += abs(body.velocity.x) * (1.0*Glober.combo / 100.0)
	tung = true
	$Sprite2D2.visible = true
	$secret2.visible = false
	get_parent().get_parent().find_child("Combo").start()
	await get_tree().create_timer(0.2).timeout
	$Sprite2D2.scale = Vector2(0.3,0.3)
	await get_tree().create_timer(0.1).timeout
	$Sprite2D2.scale = Vector2(0.15,0.15)
	await get_tree().create_timer(0.1).timeout
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Playr":
		if abs(body.velocity.x) >= 800:
			_death(body)
		else:
			if Glober.combo > 0:
				Glober.scores -= 150 * Glober.combo / 100.0
			else:
				Glober.scores -= 150
