class_name spades extends Card
## 
## This is the Spade node, it holds all of the cards for each spade.
## This allows each spade to have an attached script that is to be called when
## a card is chosen by the player. 
##
## This also allows us to change the selected animation that is associated with
## each node to change the skin that the cards have. 
##
## A copy of this node will be in the main scene as a child allowing the main
## scene to access all of the code within the scripts.
## 
## The spade's abilities in regicide:
##
## Shield against enemy attack: reduce
## the attack value of the current enemy by the attack
## value played. The shield effects of spades are
## cumulative for all spades played against this enemy
## by any player, and remain in effect until the enemy
## is defeated.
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
## 

## when the outer game loop wants to know what suit a particular card is 
## it can call this function.
func get_suit():
	return suit.Spade;

func _on_body_mouse_entered_parent() -> void:
	_on_body_mouse_entered_card()


func _on_body_mouse_exited_parent() -> void:
	_on_body_mouse_exited_card()
	
