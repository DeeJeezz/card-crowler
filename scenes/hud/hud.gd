extends Control
class_name HUD

@export_category("Player interface")
@export var hp_progress_bar: SmoothProgressBar
@export var remaining_cards_label: Label
@export_category("Buttons")
@export var show_deck_button: Button
@export var flee_button: Button
@export var pause_button: Button


func set_remaining_cards_label(current_cards_amount: int, total_cards_amount: int) -> void:
	remaining_cards_label.text = "%d / %d" % [current_cards_amount, total_cards_amount]


func set_max_hp(max_hp: int) -> void:
	hp_progress_bar.set_new_max_value(max_hp)


func set_hp(hp: int) -> void:
	hp_progress_bar.set_new_value(hp)
