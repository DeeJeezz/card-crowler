extends Control
class_name HUD

@export_category("Player interface")
@export var hp_progress_bar: SmoothProgressBar
@export var hp_label: Label
@export_category("Buttons")
@export var show_deck_button: Button
@export var flee_button: Button


func _ready() -> void:
	_connect_signals()


func _connect_signals() -> void:
	EventBus.hp_changed.connect(_on_hp_changed)
	EventBus.max_hp_changed.connect(_on_max_hp_changed)
	show_deck_button.pressed.connect(_on_show_deck_button_pressed)
	flee_button.pressed.connect(_on_flee_button_pressed)


#region Signal processing
## Updates progress bar max_value.
func _on_max_hp_changed(new_max_hp: int) -> void:
	hp_progress_bar.set_new_max_value(new_max_hp)


## Updates progress bar value.
func _on_hp_changed(new_hp: int) -> void:
	hp_progress_bar.set_new_value(new_hp)


## Requests deck visibility change.
func _on_show_deck_button_pressed() -> void:
	EventBus.deck_visibility_triggered.emit()


## Requests player flee this room.
func _on_flee_button_pressed() -> void:
	EventBus.flee_requested.emit()
#endregion
