extends RefCounted
class_name Deck

## Array of current deck cards.
var _cards: Array[Card] = []
## Custom random number generator for easier customization.
var _rng: RandomNumberGenerator = RandomNumberGenerator.new()


## Shuffles deck.
func _shuffle() -> void:
	for i in range(_cards.size() - 1, 0, -1):
		var j: int = _rng.randi_range(0, i)
		var temporary: Card = _cards[i]
		_cards[i] = _cards[j]
		_cards[j] = temporary


## Sets up the deck with the given [param cards] and [param seed_value] and shuffles it.
func initialize(cards: Array[Card], seed_value: int) -> void:
	# Copy cards to current deck.
	_cards.assign(cards)

	_rng.seed = seed_value

	_shuffle()


## Draws a [Card] if there are cards in the deck, otherwise returns [code]null[/code].
func draw() -> Card:
	if _cards.is_empty():
		return null
	return _cards.pop_front()


## Returns the number of cards left in the deck.
func remaining_count() -> int:
	return _cards.size()


## Puts [param cards] at the bottom of the deck.
func put_on_bottom(cards: Array[Card]) -> void:
	for card: Card in cards:
		if card != null:
			_cards.append(card)
