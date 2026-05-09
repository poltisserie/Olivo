extends CanvasLayer


signal start_game

func show_message(text):
	$Message.text = text
	$Message.show()
	$MessageTimer.start()
	
func show_game_over():
	show_message("You Died.")
	await $MessageTimer.timeout
	
	$Message.text = "Try not to hit the Mobs!"
	$Message.show()
	
	await get_tree().create_timer(1.0). timeout
	$StartBtn.show()
	
func update_score(score):
	$Score.text = str(score)
	

func _on_start_btn_pressed():
	$StartBtn.hide()
	start_game.emit()
	
	
func _on_message_timer_timeout():
	$Message.hide()
	
	
