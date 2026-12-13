extends Control

var twotime := 0
var tung := false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$Label.text = "COMBO METER: " + str(Glober.combo)
	$Label2.text = "COMBO TIME: " + str(Glober.combotime)
	$ColorRect/Label.text = "/ " + str(Glober.scorereq)
	if Glober.bosstime == false:
		$Sprite2D/Label.text = "Score: "+str(Glober.scores)
		if Glober.scores >= Glober.scorereq * 0.25 and Glober.scores < Glober.scorereq * 0.50:
			$Sprite2D.texture = load("res://iimages/tung1.png")
			$ColorRect.color = Color("454533")
		elif Glober.scores >= Glober.scorereq * 0.50 and Glober.scores < Glober.scorereq * 0.75:
			$Sprite2D.texture = load("res://iimages/tung2.png")
			$ColorRect.color = Color("#727200")
		elif Glober.scores >= Glober.scorereq * 0.75 and Glober.scores < Glober.scorereq:
			$Sprite2D.texture = load("res://iimages/tung3.png")
			$ColorRect.color = Color("#afaf00")
		elif Glober.scores >= Glober.scorereq:
			$Sprite2D.texture = load("res://iimages/tungdone.png")
			$ColorRect.color = Color("ffff00")
	
		if Glober.combo < 2:
			Glober.bars = 0.0
			$Sprite2D/Sprite2D.texture = load("res://iimages/bar0.png")
		elif Glober.combo >= 2 and Glober.combo < 4:
			Glober.bars = 1.0
			$Sprite2D/Sprite2D.texture = load("res://iimages/bar1.png")
		elif Glober.combo >= 4 and Glober.combo < 6:
			Glober.bars = 2.0
			$Sprite2D/Sprite2D.texture = load("res://iimages/bar2.png")
		elif Glober.combo >= 6 and Glober.combo < 8:
			Glober.bars = 3.0
			$Sprite2D/Sprite2D.texture = load("res://iimages/bar3.png")
		elif Glober.combo >= 8 and Glober.combo < 10:
			Glober.bars = 4.0
			$Sprite2D/Sprite2D.texture = load("res://iimages/bar4.png")
		elif Glober.combo >= 10 and Glober.combo < 12:
			Glober.bars = 5.0
			$Sprite2D/Sprite2D.texture = load("res://iimages/bar5.png")
		elif Glober.combo >= 12 and Glober.combo < 14:
			Glober.bars = 6.0
			$Sprite2D/Sprite2D.texture = load("res://iimages/bar6.png")
		elif Glober.combo >= 14 and Glober.combo < 16:
			Glober.bars = 7.0
			$Sprite2D/Sprite2D.texture = load("res://iimages/bar7.png")
		elif Glober.combo >= 16 and Glober.combo < 18:
			Glober.bars = 8.0
			$Sprite2D/Sprite2D.texture = load("res://iimages/bar8.png")
		elif Glober.combo >= 18 and Glober.combo < 20:
			Glober.bars = 9.0
			$Sprite2D/Sprite2D.texture = load("res://iimages/bar9.png")
		elif Glober.combo >= 20 and Glober.combo < 22:
			Glober.bars = 10.0
			$Sprite2D/Sprite2D.texture = load("res://iimages/bar10.png")
		elif Glober.combo >= 22:
			Glober.bars = 11.0
			$Sprite2D/Sprite2D.texture = load("res://iimages/bar11.png")
	else:
		if Glober.middle == false:
			$Sprite2D.texture = load("res://iimages/madashell.png")
			if tung == false:
				tung = true
				Glober.bars = 11.0
			$Sprite2D/Label.visible = false
			$ColorRect/Label.visible = false
			$ColorRect.color = Color(255,0,0,255)
			twotime = int(Glober.bars)
			$Sprite2D/Sprite2D.texture = load("res://iimages/bar"+str(twotime)+".png")
		else:
			$ColorRect2.visible = true

func _on_button_pressed() -> void:
	$"../AudioStreamPlayer2D2".play()
	get_parent().get_parent().find_child("AudioStreamPlayer").volume_db = -10.0
	get_parent().get_parent().find_child("AudioStreamPlayer").pitch_scale = 0.50
	get_parent().get_parent().find_child("AudioStreamPlayer2").play()
	$ColorRect2.visible = false
	Glober.middle = false
