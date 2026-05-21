extends VBoxContainer


var line_edits:Array[LineEdit];

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#var chidlren = get_children()

	for node in get_children():
		if node is LineEdit:
			line_edits.append(node)
			pass
		pass 
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_button_pressed() -> void:
	var values = []
	for i in line_edits:
		values.append(i.text.to_float());
	update_values.emit(values);

	pass

signal update_values(values:Array)
