extends Node2D
signal hit
signal scored
var screen_size
var gravity = 0
var jump = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	$AnimatedSprite2D.play()
	show()
	$Collider.disabled = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity = Vector2.ZERO
	
	if Input.is_action_pressed("fly"):
		velocity.y += -jump
	else:
		velocity.y += gravity
	
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)


func start(pos):
	gravity = 200
	jump = 300
	show()
	position = pos
	$Collider.disabled = false


func _on_area_entered(body: Area2D) -> void:
	if body.is_in_group("pillars") or body.is_in_group("Boundaries"):
		hide()
		hit.emit()
		$Collider.set_deferred("disabled", true)
	elif body.is_in_group("score_checker"):
		scored.emit()
