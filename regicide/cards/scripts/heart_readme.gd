class_name hearts
extends Card
## 
## This is the Heart node, it holds all of the cards for each heart.
## This allows each heart to have an attached script that is to be called when
## a card is chosen by the player. 
##
## This also allows us to change the selected animation that is associated with
## each node to change the skin that the cards have. 
##
## A copy of this node will be in the main scene as a child allowing the main
## scene to access all of the code within the scripts.
## 
## The heart's abilities in regicide:
## 
## Heal from the discard: Shuffle the discard pile then
## count out a number of cards facedown equal to the
## attack value played. Place them under the Tavern
## deck (no peeking!) then, return the discard pile to
## the table, faceup.
## 
## Each enemy is immune to the suit powers of
## cards played against them which match their suit.
## For example, players will not draw cards when a
## diamond is played against the Jack of Diamonds
## (however the number is still added to the damage
## total). The Jester can be played to cancel an enemy’s
## immunity.
##
## Animal Companions:
##
## Enemy 	dmg  health
## Jack 	10	   20
## Queen 	15	   30
## King 	20	   40
## 
## 

## when the outer game loop wants to know what suit a particular card is 
## it can call this function.
func get_suit():
	return suit.Heart;

func _on_body_mouse_entered_parent() -> void:
	_on_body_mouse_entered_card()
	


func _on_body_mouse_exited_parent() -> void:
	_on_body_mouse_exited_card()
	
