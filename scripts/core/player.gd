extends Node
class_name Player

@export var max_hp: int = 20

var hp: int:
	set(new_hp):
		hp = new_hp
		_on_hp_changed()


func _ready() -> void:
	hp = max_hp
	EventBus.max_hp_changed.emit(max_hp)
	_connect_signals()


func _connect_signals() -> void:
	EventBus.damage_dealt.connect(_on_damage_dealt)


func _on_damage_dealt(damage) -> void:
	hp -= damage


func _on_hp_changed() -> void:
	EventBus.hp_changed.emit(hp)
