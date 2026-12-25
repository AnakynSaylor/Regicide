extends Node2D


const DECKSIZE = 52;
const FACECARDDECK = 12;
const HANDSIZE = 8;

@onready var screen = $Screen;
@onready var window = get_window();
@onready var deck = $Screen/Deck;
@onready var hand_on_screen = $Screen/HandAspectRatioContainer/Hand;
@onready var castle_deck_on_screen = $Screen/CDAspectRatioContainer/Castle_deck;
@onready var castle_deck_xy = castle_deck_on_screen.get_global_position();
@onready var hand_xy = hand_on_screen.get_global_position();

var castle_deck;
var player_deck;
var hand: Array[Node2D] = [];
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	player_deck = deck.init_deck(DECKSIZE);
	castle_deck = deck.init_deck(FACECARDDECK);
	hand.resize(HANDSIZE);
	deck.fill_deck_regicide(player_deck, castle_deck);
	
	## on ready should fill the players hand with cards

	fill_hand(player_deck);
	add_top_of_cd_to_screen(castle_deck);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

## this is the function that adds 8 cards from the player_deck to the players 
## hand. Should add an animation that takes the card out of the deck and puts it
## into the players hand.
func fill_hand(_player_deck):
	for i in range(hand.size()):
		add_to_hand(i, deck.pop(_player_deck));
	

# since the global position of the control is the top left of the item
# and the global position of the cards is the center of them. 
# to fully put it in the control I have to move the card on the screen 
# to the position by adding size.x/2 and size.y/2 
# (adding moves the card down and to the right) 
func center_pivot(pos, card):
	pos += Vector2(card.card_size_x/2.0, card.card_size_y/2.0);
	return pos

## recursively zeros out the vectors of the value and all children
func zero_out(value):
	value.position = Vector2(0, 0);
	for child in value.get_children():
		if(child != null):
			zero_out(child);

## this function can have the animation for moving a card into the deck
func add_to_hand(index, value):
	hand[index] = value;
	var offset = value.card_size_x; 
	var new_position = Vector2(0, 0)
	value.reparent(hand_on_screen, true);
	zero_out(value);
	new_position.x += (index * (offset));
	
	new_position += center_pivot(value.position, value)
	
	## use the new_position of the card created above to create the animation 
	## moving the card from the deck tot he hand
	
	value.position = new_position;
	add_body_to_card(value);


## this function creates a new Area2D for the card and adds it as a child 
## of the card then shows the card.
func add_body_to_card(card: Node2D):
	var body = create_card_body(card);
	card.add_child(body);
	#print("Body: ", body.global_position);
	#print("Card: ", card.global_position);
	card.show();

## This creates an Area2D object for a card and connects the mouse entered
## and exited signals to that abject. Sets the size of the colision object to:
## Vector2(card.card_size_x, card.card_size_y) 
func create_card_body(card) -> Area2D:
	var body = Area2D.new();
	var col = CollisionShape2D.new();
	var rect = RectangleShape2D.new();
	#var color = ColorRect.new();
	
	rect.size = Vector2(card.card_size_x/2, card.card_size_y/2);
	col.shape = rect;
	#color.size = Vector2(card.card_size_x, card.card_size_y);
	
	body.set_name("Body");
	body.add_child(col);
	#body.add_child(color);
	#color.color = Color(0x2f2f2f72)
	#color.mouse_filter = 1;
	#print(color.size);
	#color.position = Vector2(-(card.card_size_x/2.0), -(card.card_size_y/2.0));
	body.mouse_entered.connect(Callable(card, "_on_body_mouse_entered"));
	body.mouse_exited.connect(Callable(card, "_on_body_mouse_exited"));
	
	return body;

## This function puts the top card of the castle deck into the top left
## of the screen
func add_top_of_cd_to_screen(new_deck):
	var card = deck.peek(new_deck);
	card.reparent(castle_deck_on_screen, true);
	zero_out(card);
	card.position = center_pivot(card.position, card);
	card.show();
	
