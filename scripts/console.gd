extends Control

@onready var input: LineEdit = $LineEdit
@onready var output: RichTextLabel = $RichTextLabel

func _ready():
    print("ready")
    input.text_submitted.connect(_on_input_submitted)

func _on_input_submitted(new_text: String) -> void:
    print("submitted")
    output.append_text(new_text + "\n")
    input.clear()
