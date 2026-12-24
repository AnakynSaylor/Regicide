extends diamonds



@export var dmg = 7;
@onready var sprite = $Seven;


func get_sprite():
	return sprite;

func _on_body_mouse_entered() -> void:
	_on_body_mouse_entered_parent()

func _on_body_mouse_exited() -> void:
	_on_body_mouse_exited_parent()
