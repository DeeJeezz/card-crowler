extends Control
class_name CardView

@export_category("Nodes")
## TextureRect for drawing the card's texture.
@export var card_texture: CardViewTexture

## Resource with card definition.
var card: Card

## How far card slides down when chosen.
const _SLIDE_DOWN_POSITION: Vector2 = Vector2(0.0, 15.0)
## How long card slides down when chosen.
const _SLIDE_DURATION: float = 0.1 # seconds

## Signal emitted with [param played_card] when player clicked card texture.
signal play_requested(played_card: Card)


func _ready() -> void:
	_connect_signals()


#region Signals processing
## Connects all signals to their handlers.
func _connect_signals() -> void:
	card_texture.clicked.connect(_on_card_texture_clicked)


## Handles clicks on the card texture.
func _on_card_texture_clicked() -> void:
	play_requested.emit(card)
	_mark_as_chosen()
#endregion


func _mark_as_chosen() -> void:
	card_texture.choose_card()


## Sets the card's properties from the resource file.
func setup_card_from_data(new_card: Card) -> void:
	card = new_card
	card_texture.set_card_texture(card.texture)
