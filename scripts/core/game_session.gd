extends RefCounted
class_name GameSession
## Controller for the current game session.

var _deck: Deck
var _state: RunState

## Emits when anything in state changes.
signal state_changed

## Room counter for restoring the flee ability.
var _after_fled_room_counter: int = 0


## Called when the player should receive damage.
func _player_receive_damage(damage: int) -> void:
	_state.hp = max(_state.hp - damage, 0)


func _can_use_weapon(monster_card: Card) -> bool:
	# If there are no monsters on top of the Weapon - player can use it freely.
	if _state.weapon_stacked_monsters.size() == 0:
		return true
	# If there is are monsters on top of the Weapon - get the last one
	# and check whether the new monster's rank is less than or equal to the last monster's rank.
	var last_monster_card: Card = _state.weapon_stacked_monsters.back()
	return monster_card.rank <= last_monster_card.rank


func _add_monster_to_weapon_stack(monster_card: Card) -> void:
	_state.weapon_stacked_monsters.append(monster_card)


## Player tries to attack monster. If the player has a Weapon, it's rank is subtracted from the damage.
func _attack_monster(monster_card: Card) -> void:
	var total_damage: int = monster_card.rank
	if _state.weapon and _can_use_weapon(monster_card):
		prints("Player tried to attack the monster with the weapon, monsters stack=", _state.weapon_stacked_monsters)
		total_damage -= _state.weapon.rank
		if _state.weapon_stacked_monsters.size() > 0:
			print(
				"Player used a weapon %s to defeat a monster %s (last monster rank is %s), received %s damage"
				% [_state.weapon.rank, monster_card.rank, _state.weapon_stacked_monsters.back().rank, total_damage]
			)
		else:
			print(
				"Player used a weapon %s to defeat a monster %s (there is no last monster), received %s damage"
				% [_state.weapon.rank, monster_card.rank, total_damage]
			)
		_add_monster_to_weapon_stack(monster_card)
	else:
		if _state.weapon_stacked_monsters.size() > 0:
			print(
				"Player has a weapon must defeat a monster %s barehanded because last monster rank is %s, received %s damage"
				% [monster_card.rank, _state.weapon_stacked_monsters.back().rank, total_damage]
			)
		else:
			print("Player must defeat a monster %s barehanded, received %s damage" % [monster_card.rank, total_damage])

	if total_damage > 0:
		_player_receive_damage(total_damage)


## Called when the player should receive healing.
func _player_receive_heal(heal: int) -> void:
	if can_heal():
		_state.hp = min(_state.hp + heal, Constants.MAX_HP)
		_state.healed_current_room = true
		print("Player received a Healing Potion %s" % heal)


## Called when the player should receive weapon.
func _player_receive_weapon(card: Card) -> void:
	_state.weapon = card
	_state.weapon_stacked_monsters.clear()
	print("Player received a Weapon %s" % card.rank)


## The flee ability becomes available again 2 rooms after its last use.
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


## Returns the number of cards in the deck.
func get_remaining_cards_amount() -> int:
	return _deck.remaining_count()


## Starts a run with the [param cards] deck and [param game_seed].
func start_run(cards: Array[Card], game_seed: int) -> void:
	_deck = Deck.new()
	_deck.initialize(cards, game_seed)

	_state = RunState.new()
	_state.hp = 20

	_state.room_cards.resize(Constants.TABLE_SIZE)
	_state.room_cards.fill(null)

	open_next_room()


## Draws next room cards.
func open_next_room() -> void:
	# Erase all played cards on new room.
	for room_card_index: int in range(_state.room_cards.size()):
		var room_card: Card = _state.room_cards[room_card_index]
		if room_card == null:
			continue
		if _state.played_card_ids.has(room_card.id):
			_state.room_cards[room_card_index] = null
	_state.played_card_ids = []

	# Flee is only available again in the second room after the previous flee.
	_try_restore_flee_ability()

	# Reset the state for the new room.
	_state.healed_current_room = false

	# Draw cards to fill empty slots on the table.
	for i in range(_state.room_cards.size()):
		if _state.room_cards[i] == null:
			var card: Card = _deck.draw()

			if card == null:
				break

			_state.room_cards[i] = card
	state_changed.emit()


## Check whether the player can flee the room.
func can_flee() -> bool:
	return not _state.fled_previous_room


## Checks whether the player can heal in this room.
func can_heal() -> bool:
	return not _state.healed_current_room


## Tries to flee the current room. If the player can flee, the room cards are moved to the bottom of the deck and a new room is opened.
func try_flee() -> bool:
	# Check if player can flee room.
	if not can_flee():
		return false

	# Return current room cards at the bottom of the deck.
	# Remove played cards from the room.
	for room_card: Card in _state.room_cards:
		if _state.played_card_ids.has(room_card.id):
			_state.room_cards.erase(room_card)
	# Append remaining cards to the end of the deck.
	_deck.put_on_bottom(_state.room_cards)
	_state.room_cards.resize(Constants.TABLE_SIZE)
	_state.room_cards.fill(null)
	# Mark in the state that the player fled the room.
	_state.fled_previous_room = true
	# Draw next room cards.
	open_next_room()
	# Request a re-render for the new room.
	state_changed.emit()

	return true


## Tries to play the chosen [param card].
func try_play_card(card: Card) -> void:
	if _state.played_card_ids.has(card.id):
		return

	match card.suit:
		# Monsters.
		Enums.CardSuit.CLUBS, Enums.CardSuit.SPADES:
			_attack_monster(card)
		# Weapons.
		Enums.CardSuit.DIAMONDS:
			_player_receive_weapon(card)
		# Health potions.
		Enums.CardSuit.HEARTS:
			_player_receive_heal(card.rank)

	_state.played_card_ids.append(card.id)
	state_changed.emit()


func player_is_dead() -> bool:
	return _state.hp <= 0
