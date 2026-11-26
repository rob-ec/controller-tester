extends Node2D

var polygons = preload("res://helpers/polygons.gd")

enum Trigger {LEFT, RIGHT}

@export var trigger: Trigger = Trigger.LEFT
@export var width: int = 80
@export var height: int = 40
@export var background: Color = Color(0.151, 0.151, 0.151, 1.0)
@export var indicator_color: Color = Color(0.183, 0.231, 0.859, 1.0)

@onready var shape: Polygon2D = $ButtonTrigger
@onready var indicator: Polygon2D = $ButtonTrigger/TriggerIndicator

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	shape.color = background
	indicator.color = indicator_color
	
	polygons.draw_rectangle_polygon(shape, width, height)
	
	# make indicator go up
	shape.scale *= -1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	_update_indicator()

func _intensity() -> float:
	if trigger == Trigger.LEFT:
		return Input.get_action_strength("trigger_left")
	
	if trigger == Trigger.RIGHT:
		return Input.get_action_strength("trigger_right")
	
	return 0.0

func _update_indicator() -> void:
	polygons.draw_rectangle_polygon(indicator, width, height * _intensity())
