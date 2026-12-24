extends Node2D


const DECKSIZE = 52;
const FACECARDDECK = 12;
const HANDSIZE = 8;
const card_size_x = 96*2;
const card_size_y = 128*2;

@onready var screen = $Screen;
@onready var window = get_window();
@onready var deck = $Screen/Deck;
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
	hand.resize(HANDSIZE);
	deck.fill_deck_regicide(player_deck, castle_deck);
	##deck.print_deck(player_deck);
	##print("\n");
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
		#this move the child nodes of deck to be child nodes of hand
		

## this function can have the animation for moving a card into the deck
func add_to_hand(index, value):
	
	hand[index] = value;

	value.sprite.scale = Vector2(2,2);
	value.set_position(hand_xy);
	value.position.x += (index * (card_size_x) + 1);
	value.position += Vector2(card_size_x/2.0, card_size_y/2.0);
	value.reparent(hand_on_screen, true);
	add_body_to_card(value);


## this function duplicates the Body collision shape in the deck and connects
func add_body_to_card(card: Node2D):

	var body = create_body(card);
	card.add_child(body);
	card.show();

func create_body(card) -> Area2D:
	var body = Area2D.new();
	var col = CollisionShape2D.new();
	var rect = RectangleShape2D.new();
	
	rect.size = Vector2(card_size_x, card_size_y);
	col.shape = rect;
	body.add_child(col);
	
	body.mouse_entered.connect(Callable(card, "_on_body_mouse_entered"));
	body.mouse_exited.connect(Callable(card, "_on_body_mouse_exited"));
	
	return body;


func add_top_of_cd_to_screen(new_deck):
	var card = deck.peek(new_deck);
	
	card.scale = Vector2(2,2);
	# I scale the sprite but not the item 
	card.set_position(castle_deck_xy);
	
	# since the global position of the control is the top left of the item
	# and the global position of the cards is the center of them. 
	# to fully put it in the control I have to move the card on the screen 
	# to the position by adding size.x/2 and size.y/2 
	# (adding moves the card down and to the right) 
	
	card.position += Vector2(card_size_x/2.0, card_size_y/2.0);
	card.show();
	
