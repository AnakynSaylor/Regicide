class_name Card extends Node2D

## this is going to be a blueprint for the cards. It will contain functions
## that any card could have or need to use

## this is an enum that we can use inside the game loop to determine what suit 
## each card is
enum suit {Club, Diamond, Heart, Spade}
const card_size_x = 96*2;
const card_size_y = 128*2;
const jump = 50;

## useful function to stop movement for a bit
func sleep(seconds: float)->void:
	await get_tree().create_timer(seconds).timeout

## This is called when any card that has a body sends the mouse_entered signal
## moves the whole card up whatever jump is set to
func _on_body_mouse_entered_card() -> void:
	await sleep(0.09)
	position.y -= jump;
	##print_tree_pretty()
	

## This is called when any card that has a body sends the mouse_exited signal
## moves the whole card down whatever jump is set to
func _on_body_mouse_exited_card() -> void:
	await sleep(0.09)
	position.y += jump;
	##print_tree_pretty()
