@tool
extends Resource
class_name CardData

@export var value: Enums.CardValue = Enums.CardValue.TWO
@export var suit: Enums.CardSuit
@export_category("Appearance")
@export var texture: Texture2D
## Title of the card, e.g. "2 of Clubs".
@export var title: String:
	get:
		if value > 10:
			return Enums.SUIT_CARD_TITLE_MAP[suit].format({ "value": Enums.CardValue.find_key(value) })
		return Enums.SUIT_CARD_TITLE_MAP[suit].format({ "value": value })
## Description of the card, e.g. "Deals 2 damage to Player".
@export_multiline var description: String:
	get:
		return Enums.SUIT_CARD_DESCRIPTION_MAP[suit].format({ "value": value })
