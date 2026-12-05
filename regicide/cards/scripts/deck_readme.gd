class_name Deck
extends Node2D
##
## This is the Deck node. This node will have functions to instantiate the 
## deck that the main game will grab from to fill the players hand. 
## This will be initialized by filling an array with each card in sorted deck 
## order, then scrambling the deck by looping through each index and generating
## a random number mod 52 then swap the card at the current index with the 
## card at the random index. I will then use the array as a stack 
## during the actual game. 
##
## Does not currently include support for Jesters.
## This is going to originally be set up for one player vs castle_deck

const DECKSIZE = 52;
const FACECARDDECK = 12;
const NUMFACECARDS = 4
@onready var cards = $Cards; ##this is the node that holds all of the cards
@onready var rand = RandomNumberGenerator.new();

## creates a create a deck with the given size
func init_deck(size):
	var deck: Array[Node2D] = [];
	deck.resize(size);
	return deck;

## This function fills the deck to play regicide splitting the face cards
## and the non-face cards into a separate deck. Then shuffling both decks.
func fill_deck_regicide(deck, castle_deck):
	## Shuffle the 4 Kings ( ) and put them facedown in
	## a pile on the table. Shuffle the 4 Queens ( ) and
	## put them facedown on top of the Kings. Shuffle the
	## 4 Jacks ( ) and put them facedown on top of the
	## Queens. This is the Castle deck.
	
	var jacks = init_deck(NUMFACECARDS); #create jacks deck 
	var queens = init_deck(NUMFACECARDS); #create queens deck
	var kings = init_deck(NUMFACECARDS); #create kings deck
	
	for i in cards.get_children(): ## loop through the suits
		for j in i.get_children(): ## loop through the cards in the suit
			##need to separate jacks, kings, queens, out
			if(j.name == "Jack"):
				jacks.push_back(j); #put all jacks in jack deck
			elif(j.name == "Queen"):
				queens.push_back(j); #put all queens in queen deck
			elif(j.name == "King"):
				kings.push_back(j); #put all kings in king deck
			else:
				deck.push_back(j);
	#shuffle all decks
	deck = scramble(deck);
	jacks = scramble(jacks);
	queens = scramble(queens);
	kings = scramble(kings);
	
	# append all facecards to the castle deck in order of
	# kings then queens then jacks
	# when we grab from the back jacks will be first then queens then kings
	castle_deck.append_array(kings); 
	castle_deck.append_array(queens);
	castle_deck.append_array(jacks);
	

## Created my own version of .shuffle() for arrays so that I can control it to be 
## as random as possible.
## NOTE attempted to make this safe for decks that are not full, but have not tested
## @parameter deck - an Array[Node2D]
## @return deck - an Array[Node2D]
func scramble(deck):
	rand.randomize(); ## reset the seed value to make more random
	for i in range(deck.size()):
		if(deck[i] != null): #skip over deck spaces that hold no cards
			var temp = deck[i]; ##save the old value of the card at that index
			var num = rand.randi() % deck.size(); # grab a random number
			
			while(deck[num] == null): #if there is nothing in that space
				num = rand.randi() % deck.size(); #try again
			
			deck[i] = deck[num]; ## move the card at the random index to the current index
			deck[num] = temp; ## move the card at the current index to the random index
	return deck;
	
## given a deck and a card (Node2D) it adds that to the end of the deck array
## @parameter deck - - an Array[Node2D]
## @parameter i - an Node2D
func push(deck, i):
	if(deck.size() == DECKSIZE - 1): ##if the stack is full return -1
		return -1;
	deck.push_back(i);

## given a deck it will remove the item at the end of the deck and return the
## removed item
## @return card - Node2D
func pop(deck):
	if(deck.is_empty()): ## if the stack is empty return -1
		return -1;
	var card = deck.pop_back();
	return card;

## given a deck it will return the value at the top of the deck
## @parameter deck - an Array[Node2D]
## @return card - the Node2D at the top of the deck.
func peek(deck):
	if(deck.is_empty()):
		return -1;
	return deck.back();

## This will print all non-null 
func print_deck(deck):
	for i in deck:
		if(i != null):
			var child_name = i.name;
			var parent_name = i.get_parent().name;
			print(child_name + " of " + parent_name);
			
