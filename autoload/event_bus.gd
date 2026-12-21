extends Node

#region Player signals
signal hp_changed(new_hp: int)
signal max_hp_changed(new_max_hp: int)
#endregion

#region Gameplay signals
signal card_chosen(card: Card)
signal damage_dealt(damage: int)
#endregion

#region Core signals
## Sent when [Game] requests [Deck] to be filled with instantiated [Card]s.
signal deck_fill_requested(cards_data: Array[CardData])
signal new_round_requested(table_size: int, cards_data: Array[CardData])
#endregion
