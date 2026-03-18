extends CanvasLayer
signal start_game
var smallTextShouldBeOnScreen = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	showSmallMessage("Press Space to Start")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func showBigMessage(text):
	$BigText.text = text
	$BigText.show()

func showSmallMessage(text):
	$SmallText.text = text
	smallTextShouldBeOnScreen = true
	while smallTextShouldBeOnScreen:
		$SmallText.show()
		$SmallTextInterval.start()
		await $SmallTextInterval.timeout
		$SmallText.hide()
		$SmallTextInterval.start()
		await $SmallTextInterval.timeout


func _on_button_pressed() -> void:
	$SmallText.hide()
	smallTextShouldBeOnScreen = false
	$BigText.hide()
	$Button.hide()
	start_game.emit()
	
func updateScore(score):
	$Score.text = str(score)
