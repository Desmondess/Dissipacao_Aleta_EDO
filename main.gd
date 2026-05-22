extends Control

@export var N = 20
@export var ALPHA = 0.1
@export var BASEQUENTE = 100.0
@export var AMBIENTE = 25.0
@export var L = 25.0
@export var DEMONSTRACAO:HBoxContainer = null;
@onready var dx = L/N;
var temperatures = []
var cells;
#@onready var cells = $HBoxContainer.get_children()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(dx)
	# Temperaturas iniciais
	for i in range(N):
		var new_cell = ColorRect.new()
		new_cell.size_flags_horizontal = Control.SIZE_EXPAND_FILL;
		if DEMONSTRACAO != null:
			DEMONSTRACAO.add_child(new_cell);


		temperatures.append(AMBIENTE)

	if DEMONSTRACAO != null:
		cells = DEMONSTRACAO.get_children()
	# Base quente
	temperatures[0] = BASEQUENTE



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):

	var max_dt = dx * dx / (2.0 * ALPHA)

	var steps = ceil(delta / max_dt)

	var sub_dt = delta / steps

	for s in range(steps):

		step_temperature(sub_dt)

	update_visuals()


func update_visuals():

	for i in range(N):

		var t = temperatures[i]

		# Interpolação de cor
		var normalized = (t - AMBIENTE) / (BASEQUENTE-AMBIENTE)

		cells[i].color = Color(
			normalized,
			0,
			1.0 - normalized
		)


func _on_button_pressed() -> void:
	for i in range(1, N -1):
		temperatures[i] = AMBIENTE;
	pass

func step_temperature(dt):

	var new_temps = temperatures.duplicate()

	var r = ALPHA * dt / (dx * dx)

	for i in range(1, N - 1):

		new_temps[i] = temperatures[i] + r * (
			temperatures[i - 1]
			- 2.0 * temperatures[i]
			+ temperatures[i + 1]
		)

	temperatures = new_temps
