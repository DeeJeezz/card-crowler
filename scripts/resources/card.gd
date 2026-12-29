@tool
extends Resource
class_name Card

@export var rank: Enums.CardRank = Enums.CardRank.TWO
@export var suit: Enums.CardSuit
@export_category("Appearance")
@export var texture: Texture2D
## Title of the card, e.g. "2 of Clubs".
@export var title: String:
	get:
		if rank > 10:
			return Enums.SUIT_CARD_TITLE_MAP[suit].format({ "rank": Enums.CardRank.find_key(rank) })
		return Enums.SUIT_CARD_TITLE_MAP[suit].format({ "rank": rank })
## Description of the card, e.g. "Deals 2 damage to Player".
@export_multiline var description: String:
	get:
		return Enums.SUIT_CARD_DESCRIPTION_MAP[suit].format({ "rank": rank })

@export var id: int:
	get:
		return int(str(rank) + str(suit))
