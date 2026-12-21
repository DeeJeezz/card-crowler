extends Resource
class_name CardData

@export var value: Enums.CardValue = Enums.CardValue.TWO
@export var suit: Enums.CardSuit
@export var texture: Texture2D
@export_multiline var description: String = "Some short description for card"
