extends Control
class_name CardView

@export_category("Nodes")
## TextureRect for drawing card's texture.
@export var card_texture: CardViewTexture
## Control that handles card description.
@export var description: CardDescription

## Resource with card definition.
var card: Card

## How far card slides down when chosen.
const _SLIDE_DOWN_POSITION: Vector2 = Vector2(0.0, 15.0)
## How long card slides down when chosen.
const _SLIDE_DURATION: float = 0.1 # seconds

signal play_requested(played_card: Card)


func _ready() -> void:
	description.hide()


#region Signals processing
## Connect all the signals to processors.
func _connect_signals() -> void:
	card_texture.hovered.connect(_on_card_texture_hovered)
	card_texture.unhovered.connect(_on_card_texture_unhovered)
	card_texture.clicked.connect(_on_card_texture_clicked)


## Processing click on card texture.
func _on_card_texture_clicked() -> void:
	play_requested.emit(card)


## Procesing hover on card texture.
func _on_card_texture_hovered() -> void:
	description.show()


## Processing unhover on card texture.
func _on_card_texture_unhovered() -> void:
	description.hide()
#endregion


## Set card's properties from resource file.
func setup_card_from_data(new_card: Card, need_to_show_description: bool = true) -> void:
	card = new_card
	card_texture.set_card_texture(card.texture)
	if need_to_show_description:
		description.set_description(card.title, card.description)
		_connect_signals()
