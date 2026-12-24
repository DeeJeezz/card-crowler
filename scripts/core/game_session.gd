extends RefCounted
class_name GameSession

var _deck: Deck
var _state: RunState

## Emits when anything in state changes.
signal state_changed

## Room counter for flee ability restore.
var _after_fled_room_counter: int = 0


## Called when player should receive damage.
func _player_receive_damage(damage: int) -> void:
	_state.hp = max(_state.hp - damage, 0)


## Called when player should receive healing.
func _player_receive_heal(heal: int) -> void:
	if can_heal():
		_state.hp = min(_state.hp + heal, Constants.MAX_HP)
		_state.healed_current_room = true


## Called when player should receive a weapon.
func _player_receive_weapon(card: Card) -> void:
	_state.weapon = card


func _try_restore_flee_ability() -> void:
	if _state.fled_previous_room:
		if _after_fled_room_counter > 0:
			_state.fled_previous_room = false
			_after_fled_room_counter = 0
		else:
			_after_fled_room_counter += 1


## Returns current state of the run.
func get_state() -> RunState:
	return _state


## Return amount of cards in the deck.
func get_remaining_cards_amount() -> int:
	return _deck.remaining_count()


## Starts run with [param cards] deck and [param game_seed].
func start_run(cards: Array[Card], game_seed: int) -> void:
	_deck = Deck.new()
	_deck.initialize(cards, game_seed)

	_state = RunState.new()
	_state.hp = 20

	open_next_room()


## Draws next room cards.
func open_next_room() -> void:
	# Flee only available in second room after previous flee.
	_try_restore_flee_ability()

	# Reset state for new room.
	_state.healed_current_room = false

	# Draw missing cards. If there is cards on the table - fill table with missing cards.
	for i in range(Constants.TABLE_SIZE - _state.room_cards.size()):
		var card: Card = _deck.draw()

		if card == null:
			break

		_state.room_cards.append(card)
	state_changed.emit()


## Checks if player can flee this room.
func can_flee() -> bool:
	return not _state.fled_previous_room


## Checks if player can heal in this room.
func can_heal() -> bool:
	return not _state.healed_current_room


## Tries to flee current room. If player can flee - flees current room to another room.
func try_flee() -> bool:
	# Check if player can flee room.
	if not can_flee():
		return false

	# Return current room cards at the bottom of the deck.
	_deck.put_on_bottom(_state.room_cards)
	_state.room_cards.clear()
	# Mark that player fled room in state.
	_state.fled_previous_room = true
	# Draw next room cards.
	open_next_room()
	# Requests render for new room.
	state_changed.emit()

	return true


## Tries to play chosen [param card].
func try_play_card(card: Card) -> void:
	_state.room_cards.erase(card)
	match card.suit:
		# Monsters.
		Enums.CardSuit.CLUBS, Enums.CardSuit.SPADES:
			print_debug("Player tried to play monsters card")
			_player_receive_damage(card.rank)
		# Weapons.
		Enums.CardSuit.DIAMONDS:
			print_debug("Player tried to grab a weapon")
			_player_receive_weapon(card)
		# Health potions.
		Enums.CardSuit.HEARTS:
			print_debug("Player tried to grab a potion")
			_player_receive_heal(card.rank)

	state_changed.emit()


func player_is_dead() -> bool:
	return _state.hp <= 0
