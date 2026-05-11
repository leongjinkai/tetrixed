extends Control

func _ready() -> void:
	print("Tetrixed - Hello World!")
	print("Game engine initialized successfully.")
	var label := $CenterContainer/Label
	label.text = "Tetrixed\nTetris but crazy!"

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().quit()
