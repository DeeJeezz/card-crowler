extends Node

#region Player signals
signal hp_changed(new_hp: int)
signal max_hp_changed(new_max_hp: int)
#endregion

#region Gameplay signals
signal card_chosen(card: Card)
signal damage_dealt(damage: int)
#engregion
