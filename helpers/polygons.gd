static func draw_circle_polygon(polygon: Polygon2D, points_nb: int, radius: float):
	var points = PackedVector2Array()
	for i in range(points_nb+1):
		var point = deg_to_rad(i * 360.0 / points_nb - 90)
		points.push_back(Vector2.ZERO + Vector2(cos(point), sin(point)) * radius)
	
	polygon.polygon = points
	
static func draw_square_polygon(polygon: Polygon2D, size: float) -> void:
	var points = PackedVector2Array()
	
	points.push_back(Vector2.ZERO)
	points.push_back(Vector2(0, size))
	points.push_back(Vector2(size, size))
	points.push_back(Vector2(size,0))
	
	polygon.polygon = points
	
static func draw_rectangle_polygon(polygon: Polygon2D, width: float, height: float) -> void:
	var points = PackedVector2Array()
	
	points.push_back(Vector2.ZERO)
	points.push_back(Vector2(width, 0))
	points.push_back(Vector2(width, height))
	points.push_back(Vector2(0, height))
	
	polygon.polygon = points
	
	
