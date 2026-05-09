extends Node

@export var enemy_scene: PackedScene
var score

var musics = []
var current_music = null
var last_music = null

var game_running = false 

func _ready():
	musics = [$BgMusic1, $BgMusic2, $BgMusic3, $BgMusic4, $BgMusic5, $LobbyMusic]
	
	$LobbyMusic.play() 

func game_over():
	game_running = false  
	
	$ScoreTimer.stop()
	$EnemyTimer.stop()
	$StartTimer.stop() 
	
	$HUD.show_game_over()
	
	if current_music:
		current_music.stop()
	

	$DeathSound.play()

func new_game():
	game_running = false
	
	get_tree().call_group("enemies", "queue_free")
	score = 0
	$Player.start($StartPos.position)
	$StartTimer.start()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready!")
	
	for m in musics:
		m.stop()
	
	var chosen = musics.pick_random()
	
	while chosen == last_music:
		chosen = musics.pick_random()
	
	current_music = chosen
	last_music = chosen
	
	current_music.play() 

func _on_score_timer_timeout():
	if not game_running: 
		return
	
	score += 1
	$HUD.update_score(score)

func _on_start_timer_timeout():
	game_running = true  
	
	$EnemyTimer.start()
	$ScoreTimer.start()

func _on_enemy_timer_timeout():
	if not game_running:  
		return
	
	var enemy = enemy_scene.instantiate()
	
	var enespawn = $EnePath/EneSpawn
	enespawn.progress_ratio = randf()
	
	var direction = enespawn.rotation + PI / 2
	enemy.position = enespawn.position
	
	direction += randf_range(-PI / 4, PI / 4)
	enemy.rotation = direction 
	
	var velocity = Vector2(randf_range(100.0, 290.0), 0.0)
	enemy.linear_velocity = velocity.rotated(direction)
	
	add_child(enemy)
