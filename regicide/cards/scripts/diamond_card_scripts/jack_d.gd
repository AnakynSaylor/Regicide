extends diamonds


## Enemy 	dmg  health
## Jack 	10	   20
## Queen 	15	   30
## King 	20	   40


@export var dmg = 10;
@export var health = 20;
@onready var sprite = $Jack;


func get_sprite():
	return sprite;

func get_health():
	return health;

func _on_body_mouse_entered() -> void:
	pass

func _on_body_mouse_exited() -> void:
	pass
