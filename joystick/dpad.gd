extends Node2D

enum DPad {
	LEFT,
	RIGHT,
	UP,
	DOWN
}

var polygons = preload("res://helpers/polygons.gd")

@export var dpad: DPad = DPad.UP
@export var size: int = 30
@export var default_color: Color = Color(0.081, 0.081, 0.081, 1.0)
@export var pressed_color: Color = Color(0.152, 0.167, 0.733, 1.0)

@onready var shape: Polygon2D = $DButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	polygons.draw_square_polygon(shape, size)
	shape.color = default_color


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if _pressed():
		shape.color = pressed_color
	else:
		shape.color = default_color


func _pressed() -> bool:
	if dpad == DPad.LEFT and Input.is_action_just_pressed("dpad_left"):
			return true
			
	if dpad == DPad.RIGHT and Input.is_action_just_pressed("dpad_right"):
			return true
			
	if dpad == DPad.UP and Input.is_action_just_pressed("dpad_up"):
			return true
			
	if dpad == DPad.DOWN and Input.is_action_just_pressed("dpad_down"):
			return true
			
	return false
