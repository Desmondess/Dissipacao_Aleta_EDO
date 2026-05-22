extends Control

var temperatures = []

var t_min = 0.0
var t_max = 100.0

func _draw():

	if temperatures.size() < 2:
		return

	var w = size.x
	var h = size.y

	for i in range(temperatures.size() - 1):

		var x1 = (float(i) / (temperatures.size() - 1)) * w
		var x2 = (float(i + 1) / (temperatures.size() - 1)) * w

		var n1 = (
			temperatures[i] - t_min
		) / (t_max - t_min)

		var n2 = (
			temperatures[i + 1] - t_min
		) / (t_max - t_min)

		var y1 = h - n1 * h
		var y2 = h - n2 * h

		draw_line(
			Vector2(x1, y1),
			Vector2(x2, y2),
			Color.RED,
			2.0
		)