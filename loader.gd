extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D/Label.text = "Score: "+str(Glober.scores)
	Glober.actualenam = 0
	Glober.combo = 0
	Glober.combotime = 3
	Glober.ratcheck = 0
	Glober.crashout = false
	Glober.scorereq *= 2
	Glober.bars = 0.0
	Glober.bosstime = false
	Glober.booscd = false
	var rand = RandomNumberGenerator.new().randi_range(2,5)
	await get_tree().create_timer(rand).timeout
	Glober.scores = 0
	get_tree().change_scene_to_file("res://control.tscn")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$Sprite2D.rotate(0.01)
