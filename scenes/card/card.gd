extends Control
class_name Card

@export_category("Nodes")
## TextureRect for drawing card's texture.
@export var card_texture: CardTexture
## Control that handles card description.
@export var description: CardDescription

@export_category("Settings")
## Resource with card definition.
@export var card_data: CardData

## Shows if card chosen by player.
var _chosen: bool = false

## How far card slides down when chosen.
const _SLIDE_DOWN_POSITION: Vector2 = Vector2(0.0, 15.0)
## How long card slides down when chosen.
const _SLIDE_DURATION: float = 0.1 # seconds


func _ready() -> void:
	description.hide()
	_setup_card_from_data()
	_connect_signals()


#region Signals processing
## Connect all the signals to processors.
func _connect_signals() -> void:
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	gui_input.connect(_on_gui_input)


## Processing mouse button click.
func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed():
			if event.button_index == MOUSE_BUTTON_LEFT:
				_choose()
				return


## Procesing mouse_entered signal.
func _on_mouse_entered() -> void:
	if not _chosen:
		card_texture.scale_up()
	description.show()
	card_texture.show_outline()


## Processing mouse_exited signal.
func _on_mouse_exited() -> void:
	card_texture.scale_down()
	description.hide()
	if not _chosen:
		card_texture.hide_outline()
#endregion


## Marks card as chosen.
func _choose() -> void:
	_chosen = true
	EventBus.card_chosen.emit(self)
	card_texture.choose_card()
	_slide_down()


## Set card's properties from resource file.
func _setup_card_from_data() -> void:
	if card_data:
		card_texture.set_card_texture(card_data.texture)
		description.set_description(card_data.description)


## Slides the card down.
func _slide_down() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "offset_transform_position", _SLIDE_DOWN_POSITION, _SLIDE_DURATION)
