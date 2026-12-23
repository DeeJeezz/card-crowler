extends RefCounted
class_name GameSession

var _deck: Deck
var _state: RunState

## Emits when anything in state changes.
signal state_changed


## Draws next room cards.
func _open_next_room() -> void:
	_state.room_cards.clear()

	for i in range(4):
		var card: Card = _deck.draw()

		if card == null:
			break

		_state.room_cards.append(card)
	state_changed.emit()


## Returns current state of the run.
func get_state() -> RunState:
	return _state


## Starts run with [param cards] deck and [param game_seed].
func start_run(cards: Array[Card], game_seed: int) -> void:
	_deck = Deck.new()
	_deck.initialize(cards, game_seed)

	_state = RunState.new()
	_state.hp = 20

	_open_next_room()


## Checks if player can flee this room.
func can_flee() -> bool:
	return not _state.fled_previous_room


## Tries to flee current room. If player can flee - flees current room to another room.
func try_flee() -> bool:
	# Check if player can flee room.
	if not can_flee():
		return false

	# Return current room cards at the bottom of the deck.
	_deck.put_on_bottom(_state.room_cards)
	# Mark that player fled room in state.
	_state.fled_previous_room = true
	# Draw next room cards.
	_open_next_room()
	# Requests render for new room.
	state_changed.emit()

	return true


## Tries to play chosen card.
func try_play_card(card: Card) -> void:
	pass
