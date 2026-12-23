class_name Card extends Node2D

## this is going to be a blueprint for the cards. It will contain functions
## that any card could have or need to use

## this is an enum that we can use inside the game loop to determine what suit 
## each card is
enum suit {Club, Diamond, Heart, Spade}

func _on_body_mouse_entered() -> void:
	self.set_position(Vector2(0, -5))


func _on_body_mouse_exited() -> void:
	self.set_position(Vector2(0, 5))
