extends diamonds


## Enemy 	dmg  health
## Jack 	10	   20
## Queen 	15	   30
## King 	20	   40


@export var dmg = 20;
@export var health = 40;
@onready var sprite = $King;


func get_sprite():
	return sprite;

func get_health():
	return health;

func _on_body_mouse_entered() -> void:
	_on_body_mouse_entered_parent()

func _on_body_mouse_exited() -> void:
	_on_body_mouse_exited_parent()
