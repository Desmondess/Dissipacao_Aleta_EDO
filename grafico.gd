extends Control

var temperatures = []
var max_value = 100
var min_value = 0

func _draw():

	if temperatures.size() < 2:
		return

	var w = size.x
	var h = size.y

	for i in range(temperatures.size() - 1):

		var x1 = (float(i) / (temperatures.size() - 1)) * w
		var x2 = (float(i + 1) / (temperatures.size() - 1)) * w

		var y1 = h - (
			temperatures[i] / max_value
		) * h

		var y2 = h - (
			temperatures[i + 1] / max_value
		) * h

		draw_line(
			Vector2(x1, y1),
			Vector2(x2, y2),
			Color.RED,
			2.0
		)