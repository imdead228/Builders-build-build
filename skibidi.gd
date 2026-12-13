extends Node2D

var ene: PackedScene = load("res://builys.tscn")
var jkk: PackedScene = load("res://kachal.tscn")
var bossss: PackedScene = load("res://boss.tscn")
var jjjjjj: PackedScene = load("res://loader.tscn")
var cd:= true
var maxen := 3
var g := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Glober.combo != 0:
		maxen += Glober.combo
	elif Glober.combo <= 0 and Glober.bosstime == false:
		maxen = 3
	else:
		maxen = 20
	if Glober.actualenam < maxen and cd == false and Glober.scores < Glober.scorereq or cd == false and Glober.bosstime == true and Glober.middle == false:
		cd = true
		if Glober.booscd == true:
			print("hello")
			Glober.booscd = false
			var ggg = bossss.instantiate()
			call_deferred("add_child",ggg)
		var mark := find_child("friendmarker").get_children()
		var anims := find_child("Anims").get_children()
		#var animes := find_child("evil").get_children()
		var ramd = RandomNumberGenerator.new().randi_range(0,1)
		if Glober.bosstime == true:
			ramd = 0
		var checcker = false
		await get_tree().create_timer(0.1).timeout
		var b
		if ramd == 0:
			b = ene.instantiate()
			call_deferred("add_child",b)
		else:
			b = jkk.instantiate()
			checcker = true
			$ddd.call_deferred("add_child",b)
		var rand = RandomNumberGenerator.new().randi_range(0,5)
		for i in range(len(mark)):
			if i == rand:
				anims[i].play()
				#var randddd = RandomNumberGenerator.new().randi_range(4,6)
				#animes[i].pitch_scale = randddd
				#animes[i].play()
				b.position = mark[i].position
				if checcker == true:
					pass
		await get_tree().create_timer(0.3).timeout
		cd = false
	else:
		if g == false and Glober.scores >= Glober.scorereq:
			g = true
			Glober.booscd = true
			_funsover()
			$Sprite2D3.visible = false
			$StaticBody2D/CollisionShape2D7.set_deferred("disabled",true)

func _on_combo_timeout() -> void:
	Glober.combotime -= 1
	if Glober.combotime <= 0:
		Glober.combo = 0
		$Combo.stop()

func _on_area_2d_4_area_entered(area: Area2D) -> void:
	if area.get_parent().name == "Playr":
		cd = false
		$AudioStreamPlayer.play()
		$Area2D4.queue_free()

func _funsover():
	while $AudioStreamPlayer.volume_db > -40:
		$AudioStreamPlayer.volume_db -= 0.25
		await get_tree().create_timer(0.1).timeout
