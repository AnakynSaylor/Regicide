class_name diamonds extends Card
## 
## This is the Diamond node, it holds all of the cards for each diamond.
## This allows each diamond to have an attached script that is to be called when
## a card is chosen by the player. 
##
## This also allows us to change the selected animation that is associated with
## each node to change the skin that the cards have. 
##
## A copy of this node will be in the main scene as a child allowing the main
## scene to access all of the code within the scripts.
## 
## The diamond's abilities in regicide:
## Draw cards: The current player draws a card. The
## other players follow in clockwise order drawing one
## card at a time until a number of cards equal to the
## attack value played have been drawn. Players that
## have reached their maximum hand size are skipped.
## Players may never draw cards over their maximum
## hand size. There is no penalty for failing to draw
## cards from an empty Tavern deck.
##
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

## when the outer game loop wants to know what suit a particular card is 
## it can call this function.
func get_suit():
	return suit.Diamond;
	
func get_dmg():
	return self.dmg;

func get_health():
	if(self.dmg <= 10):
		return 0;
	return self.get_health();

func _on_body_mouse_entered_parent() -> void:
	_on_body_mouse_entered_card()
	


func _on_body_mouse_exited_parent() -> void:
	_on_body_mouse_exited_card()
	
