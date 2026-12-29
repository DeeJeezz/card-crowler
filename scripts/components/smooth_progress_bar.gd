extends ProgressBar
class_name SmoothProgressBar
## Progress bar with smooth transitions between values.

var duration: float = 0.05

var _target_value: float
var _initial_value: float
var _time_since_last_change: float = 0.0

var _multiplier: int = 1

const _HP_LABEL_TEXT_MASK: String = "{current_value} / {max_value}"

@export var hp_label: Label

signal value_reached_target


func _process(delta: float) -> void:
	if value == _target_value:
		return

	_time_since_last_change += delta
	if _time_since_last_change >= (duration / abs(_target_value - _initial_value)):
		value += 0.5 * _multiplier
		if fmod(value, 1.0) == 0.0:
			_update_hp_label(int(value))
		_time_since_last_change = 0.0
		# Notify listeners that the progress bar value has reached the target value.
		if value == _target_value:
			value_reached_target.emit()


func _update_hp_label(hp: int) -> void:
	hp_label.text = _HP_LABEL_TEXT_MASK.format({ "current_value": hp, "max_value": int(max_value) })


func set_new_value(new_value: float) -> void:
	if new_value < value:
		_multiplier = -1
	else:
		_multiplier = 1
	_target_value = new_value
	_initial_value = value
	_update_hp_label(int(value))


func set_new_max_value(new_max_value: float) -> void:
	max_value = new_max_value
	_update_hp_label(int(value))
