extends diamonds




@export var dmg = 5;
@onready var sprite = $Five;


func get_sprite():
	return sprite;

func _on_body_mouse_entered() -> void:
	_on_body_mouse_entered_parent()

func _on_body_mouse_exited() -> void:
	_on_body_mouse_exited_parent()
