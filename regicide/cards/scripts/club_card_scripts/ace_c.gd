extends club

## This is the Ace of Clubs. This script is for stuff that only the ace of clubs
## can do, like deal 1 damage and pair itself with other cards to use their 
## abilities and add to its damage 
## (This can be done by the Ace, Two, Three, and Four of any suit)


@export var dmg = 1;
@onready var sprite = $Ace;



func get_sprite():
	return sprite;


# when the mouse enters want to lift the cards position up some number of pixels
# then highlight it
func _on_body_mouse_entered() -> void:
	_on_body_mouse_entered_parent()

func _on_body_mouse_exited() -> void:
	_on_body_mouse_exited_parent()
