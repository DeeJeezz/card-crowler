extends TextureRect
class_name CardTexture

const _OUTLINE_FADE_DURATION: float = 0.075
const _OUTLINE_MIN_OPACITY: float = 0.0
const _OUTLINE_MAX_OPACITY: float = 1.0

const _SCALED_MULTIPLIER: float = 1.025
const _SCALED_CARD_SIZE: Vector2 = Vector2(_SCALED_MULTIPLIER, _SCALED_MULTIPLIER)
const _SCALE_DURATION: float = 0.1

@export var outline_color: Color = Color.CYAN
@export var chosen_outline_color: Color = Color.YELLOW


func _ready() -> void:
	material = material.duplicate()
	_set_outline_color(outline_color)


func _set_outline_color(new_color: Color) -> void:
	(material as ShaderMaterial).set_shader_parameter("outline_color", new_color)


func _get_outline_opacity() -> float:
	return (material as ShaderMaterial).get_shader_parameter("opacity")


func _set_outline_opacity(new_opacity: float) -> void:
	(material as ShaderMaterial).set_shader_parameter("opacity", new_opacity)


func scale_up() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "offset_transform_scale", _SCALED_CARD_SIZE, _SCALE_DURATION)


func scale_down() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "offset_transform_scale", Vector2.ONE, _SCALE_DURATION)


func show_outline() -> void:
	var tween: Tween = create_tween()
	var current_opacity: float = _get_outline_opacity()
	tween.tween_method(_set_outline_opacity, current_opacity, _OUTLINE_MAX_OPACITY, _OUTLINE_FADE_DURATION)


func hide_outline() -> void:
	var tween: Tween = create_tween()
	var current_opacity: float = _get_outline_opacity()
	tween.tween_method(_set_outline_opacity, current_opacity, _OUTLINE_MIN_OPACITY, _OUTLINE_FADE_DURATION)


func set_card_texture(new_texture: Texture2D) -> void:
	if new_texture:
		texture = new_texture
	else:
		texture = texture.create_placeholder()
		push_warning('Card texture is not set')


func choose_card() -> void:
	_set_outline_color(chosen_outline_color)
