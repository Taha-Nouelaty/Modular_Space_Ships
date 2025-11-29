extends Control

var game_node = null
@onready var total_label = $Panel/Total 
@onready var buy_1_button = $Panel/Buy1 
@onready var buy_2_button = $Panel/Buy2 
@onready var buy_3_button = $Panel/Buy3 

func _ready() -> void:
	if game_node:
		update_total_display(game_node.total_points)

func update_total_display(new_total_points: int):
	if is_instance_valid(total_label):
		total_label.text = "TOTAL: " + str(new_total_points)
	
	_update_button_states()

func _update_button_states():
	if game_node == null or game_node.player == null:
		return

	var player = game_node.player
	var current_points = game_node.total_points

	if player.has_cpu:
		buy_1_button.disabled = true
		buy_1_button.text = "PURCHASED"
	else:
		buy_1_button.disabled = current_points < player.CPU_COST
		buy_1_button.text = "BUY " + str(player.CPU_COST / 1000) + "K"

	if player.has_storage:
		buy_2_button.disabled = true
		buy_2_button.text = "PURCHASED"
	else:
		buy_2_button.disabled = current_points < player.STORAGE_COST
		buy_2_button.text = "BUY " + str(player.STORAGE_COST / 1000) + "K"

	if player.has_ram:
		buy_3_button.disabled = true
		buy_3_button.text = "PURCHASED"
	else:
		buy_3_button.disabled = current_points < player.RAM_COST
		buy_3_button.text = "BUY " + str(player.RAM_COST / 1000) + "K"


func _on_return_pressed() -> void:
	if game_node:
		game_node.save_game()
	hide()
	$"../Main_menu".show()


func _on_buy_1_pressed() -> void:
	if game_node:
		game_node.purchase_upgrade("cpu")


func _on_buy_2_pressed() -> void:
	if game_node:
		game_node.purchase_upgrade("storage")


func _on_buy_3_pressed() -> void:
	if game_node:
		game_node.purchase_upgrade("ram")
