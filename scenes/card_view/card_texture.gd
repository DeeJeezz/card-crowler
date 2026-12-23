extends TextureRect
class_name CardViewTexture

const _OUTLINE_FADE_DURATION: float = 0.075
const _OUTLINE_MIN_OPACITY: float = 0.0
const _OUTLINE_MAX_OPACITY: float = 1.0

const _SCALED_MULTIPLIER: float = 1.025
const _SCALED_CARD_SIZE: Vector2 = Vector2(_SCALED_MULTIPLIER, _SCALED_MULTIPLIER)
const _SCALE_DURATION: float = 0.1

@export_category("Visual settings")
@export_group("Outline")
@export var outline_color: Color = Color.CYAN
@export var chosen_outline_color: Color = Color.YELLOW
@export_group("Tilt")
@export var max_tilt: float = 15.0
@export var tilt_speed: float = 12.0

var _hovered: bool = false
var _current_tilt: Vector2 = Vector2.ZERO
var _always_show_outline: bool = false

signal hovered
signal unhovered
signal clicked


func _ready() -> void:
	material = material.duplicate()
	_set_outline_color(outline_color)
	_connect_signals()


func _connect_signals() -> void:
	mouse_entered.connect(_hover)
	mouse_exited.connect(_unhover)
	gui_input.connect(_on_gui_input)


#region Signals processing
## Process user clicks on card.
func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			clicked.emit()
			return


## Process mouse over the card.
func _hover() -> void:
	_hovered = true
	_scale_up()
	_show_outline()
	hovered.emit()


## Process mouse leaves the card.
func _unhover() -> void:
	_hovered = false
	_scale_down()
	if not _always_show_outline:
		_hide_outline()
	unhovered.emit()

#endregion


func _process(delta: float) -> void:
	var weight: float = 1.0 - exp(-tilt_speed * delta)
	var target_tilt: Vector2 = Vector2.ZERO

	if _hovered and size.x > 0.0 and size.y > 0.0:
		var pos := get_local_mouse_position() / size * 2.0 - Vector2.ONE
		pos = pos.clamp(-Vector2.ONE, Vector2.ONE)
		target_tilt = Vector2(-pos.y, pos.x) * deg_to_rad(max_tilt)

	_current_tilt = _current_tilt.lerp(target_tilt, weight)
	_set_tilt(_current_tilt)


func _set_tilt(tilt_value: Vector2) -> void:
	(material as ShaderMaterial).set_shader_parameter("tilt", tilt_value)


func _set_outline_color(new_color: Color) -> void:
	(material as ShaderMaterial).set_shader_parameter("outline_color", new_color)


func _get_outline_opacity() -> float:
	return (material as ShaderMaterial).get_shader_parameter("opacity")


func _set_outline_opacity(new_opacity: float) -> void:
	(material as ShaderMaterial).set_shader_parameter("opacity", new_opacity)


func _scale_up() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "offset_transform_scale", _SCALED_CARD_SIZE, _SCALE_DURATION)


func _scale_down() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "offset_transform_scale", Vector2.ONE, _SCALE_DURATION)


func _show_outline() -> void:
	var tween: Tween = create_tween()
	var current_opacity: float = _get_outline_opacity()
	tween.tween_method(_set_outline_opacity, current_opacity, _OUTLINE_MAX_OPACITY, _OUTLINE_FADE_DURATION)


func _hide_outline() -> void:
	var tween: Tween = create_tween()
	var current_opacity: float = _get_outline_opacity()
	tween.tween_method(_set_outline_opacity, current_opacity, _OUTLINE_MIN_OPACITY, _OUTLINE_FADE_DURATION)


func set_card_texture(new_texture: Texture2D) -> void:
	if new_texture:
		texture = new_texture
	else:
		texture = texture.create_placeholder()
		push_warning("Card texture is not set")


func choose_card() -> void:
	_set_outline_color(chosen_outline_color)
	_show_outline()
	_always_show_outline = true
