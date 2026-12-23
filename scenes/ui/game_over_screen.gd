extends Control
class_name GameOverScreen

@export_category("Settings")
@export_range(0, 1, 0.05, "suffix:seconds") var fade_in_duration: float = 0.15
@export_category("Buttons")
@export var restart_button: Button
@export var quit_button: Button


func fade_in() -> void:
	modulate.a = 0
	visible = true
	var tween: Tween = create_tween()
	tween.tween_property(self, "modulate:a", 1, fade_in_duration)
