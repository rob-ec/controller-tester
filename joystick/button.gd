extends Node2D

enum ButtonType {
	Y,
	X,
	B,
	A
}

var polygons = preload("res://helpers/polygons.gd")

@onready var button: Polygon2D = $Button

@export var button_type: ButtonType = ButtonType.A
@export var radius: float = 15.0
@export var default_color: Color
@export var pressed_color: Color

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_set_pressed_color()
	
	var points_nb = max(8, int(radius * 2))
	default_color = Color(0.081, 0.081, 0.081, 1.0)
	
	polygons.draw_circle_polygon(button, points_nb, radius)
	button.color = default_color


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if _pressed():
		button.color = pressed_color
	else:
		button.color = default_color

func _set_pressed_color() -> void:
	if button_type == ButtonType.X:
		pressed_color = Color(0.251, 0.292, 0.851, 1.0)
		return
	
	if button_type == ButtonType.B:
		pressed_color = Color(0.733, 0.0, 0.0, 1.0)
		return
		
	if button_type == ButtonType.Y:
		pressed_color = Color(0.543, 0.33, 0.0, 1.0)
		return
	
	if button_type == ButtonType.A:
		pressed_color = Color(0.121, 0.453, 0.307, 1.0)
		return
	
	pressed_color = Color(0.745, 0.509, 0.98, 1.0)

func _pressed() -> bool:
	if (button_type == ButtonType.Y) and Input.is_action_just_pressed("button_up"):
		return true
	
	if (button_type == ButtonType.X) and Input.is_action_just_pressed("button_left"):
		return true
	
	if (button_type == ButtonType.A) and Input.is_action_just_pressed("button_down"):
		return true
		
	if (button_type == ButtonType.B) and Input.is_action_just_pressed("button_right"):
		return true
	
	return false
