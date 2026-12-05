extends diamonds


## Enemy 	dmg  health
## Jack 	10	   20
## Queen 	15	   30
## King 	20	   40


@export var dmg = 15;
@export var health = 30;
@onready var sprite = $Queen;


func get_sprite():
	return sprite;

func get_health():
	return health;
## unsure what functions are going to be needed in this class until I
## figure out how I am going to set up the actual game
