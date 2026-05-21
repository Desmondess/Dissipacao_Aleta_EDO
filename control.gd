extends Control

@export var N = 20
@export var m2 = 0.1
@export var BASEQUENTE = 100.0
@export var AMBIENTE = 25.0
@export var L = .5
@export var h = 20.0
@export var P = .0004
@export var k = 320
@export var A = .04
@export var DEMONSTRACAO:HBoxContainer = null;
@export var INFODISPLAY:Label = null;
@onready var dx = L/N;
var temperatures = []
var cells;
#@onready var cells = $HBoxContainer.get_children()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	m2 = (h*P)/(k*A)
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

	INFODISPLAY.text = ("Base Quente: " + str(BASEQUENTE) + "\n" +
	"Ambiente: " + str(AMBIENTE) + "\n" +
	"Tamanho da Barra: " + str(L) + "\n" +
	"coeficiente de convecção: " + str(h) + "\n" +
	"perímetro exposto ao ar: " + str(P) + "\n" +
	"condutividade térmica: " + str(k) + "\n" +
	"área da seção transversal: " + str(A) + "\n" +
	"M²: " + str(m2));
	



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var new_temps = temperatures.duplicate()
	
	#var dt = min(delta, dx * dx / (2.0 * m2))
	dx = L/N;
	var r = m2*(dx*dx)

	for i in range(1, N - 1):

		new_temps[i] = solucao_numerica(i)

	temperatures = new_temps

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


#func _on_button_pressed() -> void:
#	for i in range(1, N -1):
#		temperatures[i] = AMBIENTE;
#	pass


func _on_editor_update_values(values: Array) -> void:
	print(values[3])
	for i in values.size():
		if not values[i] <= 0:
			match i:
				0: 
					BASEQUENTE = values[0]
				1:
					AMBIENTE = values[1]
				2:
					L = values[2]
				3:
					N = values[3]
				4:
					h = values[4]
				5:
					P = values[5]
				6:
					k = values[6]
				7:
					A = values[7]


	m2 = (h*P)/(k*A)

	print(N)


	INFODISPLAY.text = ("Base Quente: " + str(BASEQUENTE) + "\n" +
	"Ambiente: " + str(AMBIENTE) + "\n" +
	"Tamanho da Barra: " + str(L) + "\n" +
	"coeficiente de convecção: " + str(h) + "\n" +
	"perímetro exposto ao ar: " + str(P) + "\n" +
	"condutividade térmica: " + str(k) + "\n" +
	"área da seção transversal: " + str(A) + "\n" +
	"M²: " + str(m2));

	populate_demonstration(N)
	
	
	#print(values[0])
	pass # Replace with function body.

func populate_demonstration(n:int) -> void:
	
	for i in DEMONSTRACAO.get_children():
		i.free();

	temperatures = []
	
	for i in range(n):
		var new_cell = ColorRect.new()
		new_cell.size_flags_horizontal = Control.SIZE_EXPAND_FILL;
		if DEMONSTRACAO != null:
			DEMONSTRACAO.add_child(new_cell);

		temperatures.append(AMBIENTE)

	if DEMONSTRACAO != null:
		cells = DEMONSTRACAO.get_children()
	# Base quente
	temperatures[0] = BASEQUENTE

	for i in range(1, N -1):
		temperatures[i] = AMBIENTE;
	pass

func solucao_numerica(i: int):
	return (temperatures[i-1] + temperatures[i+1]) / 2