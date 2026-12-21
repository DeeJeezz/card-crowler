extends Control
class_name CardDescription

@export var description_label: RichTextLabel


func set_description(text: String) -> void:
	description_label.text = text
