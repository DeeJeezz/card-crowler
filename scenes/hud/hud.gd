extends Control
class_name HUD

@export var hp_progress_bar: SmoothProgressBar
@export var hp_label: Label


func _ready() -> void:
	_connect_signals()


func _connect_signals() -> void:
	EventBus.hp_changed.connect(_on_hp_changed)
	EventBus.max_hp_changed.connect(_on_max_hp_changed)


func _on_max_hp_changed(new_max_hp: int) -> void:
	hp_progress_bar.set_new_max_value(new_max_hp)


func _on_hp_changed(new_hp: int) -> void:
	hp_progress_bar.set_new_value(new_hp)
