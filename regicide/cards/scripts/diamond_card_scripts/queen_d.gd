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

func _on_body_mouse_entered() -> void:
	pass

func _on_body_mouse_exited() -> void:
	pass
