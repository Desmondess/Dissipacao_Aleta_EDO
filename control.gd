extends Control

@export var N = 20
@export var BASEQUENTE = 100.0
@export var AMBIENTE = 25.0
@export var L = .5
@export var h = 20.0
@export var P = .0004
@export var k = 320
@export var A = .04
@onready var m2 = (h*P)/(k*A)
@onready var m = sqrt(m2)
@export var DemonstracaoNum:HBoxContainer = null;
@export var DemonstracaoAn:HBoxContainer = null;
@export var ViewSlider:Slider = null;
@export var INFODISPLAY:Label = null;
@export var GraphAn:Node = null
@export var GraphNum:Node = null
@export var TempAn:Label = null
@export var TempNum:Label = null
var temperaturas_n = []
var temperaturas_a = []
var cells_n;
var cells_a;

func _ready() -> void:
	ViewSlider.max_value = N
	# Temperaturas iniciais
	for i in range(N):
		if DemonstracaoNum != null:
			var new_cell = ColorRect.new()
			new_cell.size_flags_horizontal = Control.SIZE_EXPAND_FILL;
			DemonstracaoNum.add_child(new_cell);
		if DemonstracaoAn != null:
			var new_cell2 = ColorRect.new()
			new_cell2.size_flags_horizontal = Control.SIZE_EXPAND_FILL;
			DemonstracaoAn.add_child(new_cell2);


		temperaturas_n.append(AMBIENTE)
		temperaturas_a.append(AMBIENTE)

	if DemonstracaoNum != null:
		cells_n = DemonstracaoNum.get_children()
	if DemonstracaoAn != null: 
		cells_a = DemonstracaoAn.get_children()
	# Base quente
	temperaturas_n[0] = BASEQUENTE
	temperaturas_a[0] = BASEQUENTE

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
	var new_temps_n = temperaturas_n.duplicate()
	var new_temps_a = temperaturas_a.duplicate()	
	#var dt = min(delta, dx * dx / (2.0 * m2))
	#dx = L/N;
	#var r = m2*(dx*dx)

	for i in range(1, N - 1):

		new_temps_n[i] = solucao_numerica(i)
		new_temps_a[i] = solucao_analitica(i)

	temperaturas_n = new_temps_n
	temperaturas_a = new_temps_a

	if GraphAn != null:
		GraphAn.t_max = BASEQUENTE
		GraphAn.t_min = AMBIENTE
		GraphAn.temperatures = temperaturas_a
		GraphAn.queue_redraw()
	if GraphNum != null:
		GraphNum.t_max = BASEQUENTE
		GraphNum.t_min = AMBIENTE
		GraphNum.temperatures = temperaturas_n
		GraphNum.queue_redraw()

	TempAn.text = str(temperaturas_a[ViewSlider.value-1])
	TempNum.text = str(temperaturas_n[ViewSlider.value-1])

	update_visuals()



func update_visuals():

	for i in range(N):

		var tn = temperaturas_n[i]
		var ta = temperaturas_a[i]

		# Interpolação de cor
		var normalized_n = (tn - AMBIENTE) / (BASEQUENTE-AMBIENTE)

		cells_n[i].color = Color(
			normalized_n,
			0,
			1.0 - normalized_n
		)
		var normalized_a = (ta - AMBIENTE) / (BASEQUENTE-AMBIENTE)

		cells_a[i].color = Color(
			normalized_a,
			0,
			1.0 - normalized_a
		)


#func _on_button_pressed() -> void:
#	for i in range(1, N -1):
#		temperaturas_n[i] = AMBIENTE;
#	pass


func _on_editor_update_values(values: Array) -> void:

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

	ViewSlider.max_value = N

	m2 = (h*P)/(k*A)
	m = sqrt(m2)
	

	INFODISPLAY.text = ("Base Quente: " + str(BASEQUENTE) + "\n" +
	"Ambiente: " + str(AMBIENTE) + "\n" +
	"Tamanho da Barra: " + str(L) + "\n" +
	"coeficiente de convecção: " + str(h) + "\n" +
	"perímetro exposto ao ar: " + str(P) + "\n" +
	"condutividade térmica: " + str(k) + "\n" +
	"área da seção transversal: " + str(A) + "\n" +
	"M²: " + str(m2)+
	"M: " + str(m))
	

	populate_demonstration(N)
	
	
	#print(values[0])
	pass # Replace with function body.

func populate_demonstration(n:int) -> void:
	
	for i in DemonstracaoNum.get_children():
		i.free();
	for i in DemonstracaoAn.get_children():
		i.free();

	temperaturas_n = []
	temperaturas_a = []
	
	for i in range(n):
		if DemonstracaoNum != null:
			var new_cell = ColorRect.new()
			new_cell.size_flags_horizontal = Control.SIZE_EXPAND_FILL;
			DemonstracaoNum.add_child(new_cell);
			temperaturas_n.append(AMBIENTE)
		if DemonstracaoAn !=null:
			var new_cell = ColorRect.new()
			new_cell.size_flags_horizontal = Control.SIZE_EXPAND_FILL;
			DemonstracaoAn.add_child(new_cell);
			temperaturas_a.append(AMBIENTE)

		
		
	if DemonstracaoNum != null:
		cells_n = DemonstracaoNum.get_children()
	if DemonstracaoAn != null:
		cells_a = DemonstracaoAn.get_children()
	# Base quente
	temperaturas_n[0] = BASEQUENTE
	temperaturas_a[0] = BASEQUENTE

	for i in range(1, N -1):
		temperaturas_n[i] = AMBIENTE;
		temperaturas_a[i] = AMBIENTE;
	pass

func solucao_numerica(i: int):
	return (temperaturas_n[i-1] + temperaturas_n[i+1]) / 2
	
func solucao_analitica(i:int) -> float:
	var dx = L/(N)
	return BASEQUENTE + ((AMBIENTE - BASEQUENTE)/L)*dx*(i+.5)
