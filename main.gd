extends Node
@export var pillar_scene: PackedScene
var score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Player.position = $StartingPos.position
	$Player.position.y += 125
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass




func _on_pillar_timer_timeout():
	var pillar = pillar_scene.instantiate()
	var pillarSpawnLoc = $PillarSpawnPath/PillarSpawnerLocation
	pillarSpawnLoc.progress_ratio = randf_range(0.3, 0.7)
	
	pillar.position = pillarSpawnLoc.position
	
	add_child(pillar)


func game_over() -> void:
	$ColorRect.color = "ff0000"
	$HUD.showBigMessage("Game Over :(")
	$HUD.showSmallMessage("Press Space to Restart")
	$PillarTimer.stop()
	$HUD/Button.show()

func _on_hud_start_game() -> void:
	$ColorRect.color = "279acc"
	get_tree().call_group("pillars", "queue_free")
	$Player.start($StartingPos.position)
	$PillarTimer.start()
	score = 0
	$HUD.updateScore(score)


func _on_player_scored() -> void:
	score += 1
	$HUD.updateScore(score)
