extends Node
@export var table_res: RichTextLabel


# Called when the node enters the scene tree for the first time.
func _ready():
	var file_path = "user://results.txt"
	var text_to_show = ""
	
	# Проверяем, существует ли файл с результатами
	if FileAccess.file_exists(file_path):
		var file = FileAccess.open(file_path, FileAccess.READ)
		while not file.eof_reached():
			var line = file.get_line()
			if line != "":
				text_to_show += line + "\n"
		file.close()
	else:
		text_to_show = "Пока нет сохраненных результатов. :p"
		
	# Выводим текст в RichTextLabel (убедитесь, что имя узла совпадает)
	$RichTextLabel.text = text_to_show


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_back_pressed() -> void:
		get_tree().change_scene_to_file('res://scenes/Menu.tscn')
