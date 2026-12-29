extends Control
class_name CardDescription

@export var description_label: RichTextLabel


func set_description(card_title: String, description: String) -> void:
	description_label.text = description_label.text.format(
		{ "title": card_title, "description": description }
	)
