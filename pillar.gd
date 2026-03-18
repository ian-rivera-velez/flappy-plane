extends Area2D
signal scored
var speed = 200

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var topPillar_types = Array($Top.sprite_frames.get_animation_names())
	var bottomPillar_types = Array($Bottom.sprite_frames.get_animation_names())
	$Top.animation = topPillar_types.pick_random()
	$Bottom.animation = bottomPillar_types.pick_random()
	
	if $Top.animation == "bird":
		$Top.position.y = -314
	elif $Top.animation == "spiderman":
		$Top.position = Vector2(6, -191)
		$Top.scale = Vector2(0.223, 0.205)
	elif $Top.animation == "storm":
		$Top.position.y = -233.5
		$Top.scale = Vector2(1, 1.285)
	elif $Top.animation == "sun":
		$Top.position = Vector2(0, -222)
		$Top.scale = Vector2(0.726, 0.528)
	elif $Top.animation == "dragon":
		$Top.position = Vector2(4, -155.25)
		$Top.scale = Vector2(0.5, 0.563)

	if $Bottom.animation == "2":
		$Bottom.position = Vector2(3, 249)
		$Bottom.scale = Vector2(0.635, 0.629)
	elif $Bottom.animation == "statue":
		$Bottom.position = Vector2(4, 239)
		$Bottom.scale = Vector2(0.099, 0.099)
	elif $Bottom.animation == "eiffel_tower":
		$Bottom.position = Vector2(7, 244)
		$Bottom.scale = Vector2(0.269, 0.324)
		
	$Top.play()
	$Bottom.play()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity = Vector2.ZERO
	velocity.x = -speed
	position += velocity * delta

func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
