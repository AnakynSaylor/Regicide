extends Node2D


const DECKSIZE = 52;
const FACECARDDECK = 12;
@onready var screen = $Screen;
@onready var window = get_window();
@onready var deck = $Screen/Deck;
const card_size_x = 96*2;
const card_size_y = 128*2;
@onready var hand_on_screen = $Screen/Hand;
@onready var castle_deck_on_screen = $Screen/Castle_deck;
@onready var castle_deck_xy = castle_deck_on_screen.get_global_position();
@onready var hand_xy = hand_on_screen.get_global_position();
var castle_deck;
var player_deck;

var hand: Array[Node2D] = [];
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	screen.size = window.size;
	player_deck = deck.init_deck(DECKSIZE);
	castle_deck = deck.init_deck(FACECARDDECK);
	hand.resize(8); #hand can only hold 8 cards
	deck.fill_deck_regicide(player_deck, castle_deck);
	##deck.print_deck(player_deck);
	print("\n");
	##deck.print_deck(castle_deck);
	
	
	## on ready should fill the players hand with cards

	fill_hand(player_deck);
	add_top_of_cd_to_screen(castle_deck);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func fill_hand(_player_deck):
	for i in range(hand.size()):
		add_to_hand(i, deck.pop(_player_deck));

## this function can have the animation for moving a card into the deck
func add_to_hand(index, value):
	
	hand[index] = value;

	value.sprite.scale = Vector2(2,2);
	value.set_position(hand_xy);
	value.position.x += index * (card_size_x);
	value.position += Vector2(card_size_x/2.0, card_size_y/2.0);
	value.show();
	
	
func add_top_of_cd_to_screen(new_deck):
	var card = deck.peek(new_deck);
	
	card.sprite.scale = Vector2(2,2);
	card.set_position(castle_deck_xy);
	# since the global position of the control is the top left of the item
	# and the global position of the cards is the center of them. 
	# to fully put it in the control I could do two things:
	# - move the card on the screen to the position by adding size.x/2 and size.y/2
	# - change the pivot point of the cards to all be the top left. <-- unsure if this will work
	# going to use the first one for now
	
	card.position += Vector2(card_size_x/2.0, card_size_y/2.0);
	card.show();
	
