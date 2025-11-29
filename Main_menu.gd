extends Control


func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()


func set_total_points(value: int) -> void:
	$Panel/TotalPointsLabel.text = "TOTAL POINTS: " + str(value)

func set_score(value: int) -> void:
	$Panel/ScoreLabel.text = "SCORE: " + str(value)


func _on_restart_button_2_pressed() -> void:
	hide()
	$"../Shop".show()
	
