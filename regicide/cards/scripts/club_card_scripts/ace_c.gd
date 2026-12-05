extends club

## This is the Ace of Clubs. This script is for stuff that only the ace of clubs
## can do, like deal 1 damage and pair itself with other cards to use their 
## abilities and add to its damage 
## (This can be done by the Ace, Two, Three, and Four of any suit)


@export var dmg = 1;
@onready var sprite = $Ace;



func get_sprite():
	return sprite;

## unsure what functions are going to be needed in this class until I
## figure out how I am going to set up the actual game

# when the mouse enters want to lift the cards position up some number of pixels
# then highlight it
func _on_body_mouse_entered() -> void:
	pass # Replace with function body.


func _on_body_mouse_exited() -> void:
	pass # Replace with function body.
