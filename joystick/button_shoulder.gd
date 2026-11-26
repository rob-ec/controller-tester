extends Node2D

var polygons = preload("res://helpers/polygons.gd")

enum ButtonSide {LEFT, RIGHT}

@export var side: ButtonSide = ButtonSide.LEFT
@export var width: int = 100
@export var height: int = 20
@export var background: Color = Color(0.151, 0.151, 0.151, 1.0)
@export var pressed_color: Color = Color(0.183, 0.231, 0.859, 1.0)

@onready var shape: Polygon2D = $Buttton
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	shape.color = background
	polygons.draw_rectangle_polygon(shape, width, height)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if _is_pressed():
		shape.color = pressed_color
	else:
		shape.color = background

func _is_pressed() -> bool:
	if side == ButtonSide.LEFT:
		return Input.is_action_just_pressed("button_l")
	
	if side == ButtonSide.RIGHT:
		return Input.is_action_just_pressed("button_r")
	
	return false
