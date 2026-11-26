extends Node2D

var polygons = preload("res://helpers/polygons.gd")

enum Stick {LEFT, RIGHT}

@export var stick: Stick = Stick.LEFT
@export var radius: float = 50.0
@export var background: Color
@export var stick_color: Color
@export var stick_color_pressed: Color = Color(0.213, 0.336, 0.747, 1.0)

@onready var cyrcle: Polygon2D = $Stick
@onready var inner_cyrcle: Polygon2D = $Stick/Internal
@onready var inner_cyrcle_radius = radius * 0.7

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var points_nb = max(8, int(radius * 2))
	
	background = Color(0.796, 0.796, 0.796, 1.0)
	stick_color = Color(0.081, 0.081, 0.081, 1.0)
	
	cyrcle.color = background
	inner_cyrcle.color = stick_color
	
	polygons.draw_circle_polygon(cyrcle, points_nb, radius)
	polygons.draw_circle_polygon(inner_cyrcle, points_nb, inner_cyrcle_radius)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var available_space = radius - inner_cyrcle_radius
	var movement = available_space * input_vector()
	inner_cyrcle.position = movement
	
	if _is_pressed():
		inner_cyrcle.color = stick_color_pressed
	else:
		inner_cyrcle.color = stick_color

func _is_pressed() -> bool:
	if stick == Stick.LEFT:
		return Input.is_action_just_pressed("button_stick_l")
	
	if stick == Stick.RIGHT:
		return Input.is_action_just_pressed("button_stick_r")
	
	return false

func input_vector() -> Vector2:
	if stick == Stick.LEFT:
		return Input.get_vector("move_left", "move_right", "move_up", "move_down")
		
	return Input.get_vector("look_left", "look_right", "look_up", "look_down")
