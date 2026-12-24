extends diamonds

## This is the Three of Diamonds. This script is for stuff that only the ace of clubs
## can do, like deal 1 damage and pair itself with other cards to use their 
## abilities and add to its damage 
## (This can be done by the Ace, Two, Three, and Four of any suit)


@export var dmg = 3;
@onready var sprite = $Three;


func get_sprite():
	return sprite;

func _on_body_mouse_entered() -> void:
	_on_body_mouse_entered_parent()

func _on_body_mouse_exited() -> void:
	_on_body_mouse_exited_parent()
