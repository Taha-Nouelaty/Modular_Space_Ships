extends Node2D

@export var enemy_scences: Array[PackedScene] = []

@onready var player_spawn_pos = $PlayerSpawnPos
@onready var laser_container = $LaserContainer
@onready var timer = $EnemySpawnTimer
@onready var enemy_container = $EnemyContainer
@onready var hud = $UILayer/HUD
@onready var gos = $UILayer/Main_menu
@onready var shop = $UILayer/Shop
@onready var pb = $ParallaxBackground

var player = null
var score := 0:
	set(value):
		score = value 
		hud.score = score

var total_points: int = 0

var scroll_speed = 100

func _ready() -> void:
	var save_file = FileAccess.open("user://save.data", FileAccess.READ)
	if save_file != null:
		total_points = save_file.get_32()
	else:
		total_points = 0
		save_game()
	
	score = 0
	player = get_tree().get_first_node_in_group("player")
	assert(player != null)
	player.global_position = player_spawn_pos.global_position
	player.laser_shot.connect(_on_player_laser_shot)
	player.killed.connect(_on_player_killed)
	
func save_game():
	# 2. Fix: Fixed typo "save.date" -> "save.data"
	var save_file = FileAccess.open("user://save.data", FileAccess.WRITE)
	save_file.store_32(total_points)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	elif Input.is_action_pressed("reset"):
		get_tree().reload_current_scene()
	
	if timer.wait_time > 0.5:
		timer.wait_time -= delta* 0.005
	elif timer.wait_time < 0.5:
		timer.wait_time = 0.5
	
	pb.scroll_offset.y = delta*scroll_speed
	if pb.scroll_offset.y >= 960:
		pb.scroll_offset.y = 0
	print(pb.scroll_offset.y)


func _on_player_laser_shot(laser_scene, location):
	var laser = laser_scene.instantiate()
	laser.global_position = location
	laser_container.add_child(laser)

func _on_enemy_spawn_timer_timeout() -> void:
	var e = enemy_scences.pick_random().instantiate()
	e.global_position = Vector2(randf_range(50, 500), -50)
	e.killed.connect(_on_enemy_killed)
	enemy_container.add_child(e)

func _on_enemy_killed(points):
	score += points
	total_points += points
	print("Run Score: ", score, " Total Wallet: ", total_points)
	
func _on_player_killed():
	gos.set_score(score)
	gos.set_total_points(total_points) 
	save_game()
	await get_tree().create_timer(1.5).timeout
	gos.visible = true
