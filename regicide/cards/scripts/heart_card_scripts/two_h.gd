extends hearts

## This is the Two of Hearts. This script is for stuff that only the ace of clubs
## can do, like deal 2 damage and pair itself with other cards to use their 
## abilities and add to its damage 
## (This can be done by the Ace, Two, Three, and Four of any suit)


@export var dmg = 2;
@onready var sprite = $Two;


func get_sprite():
	return sprite;

## unsure what functions are going to be needed in this class until I
## figure out how I am going to set up the actual game
