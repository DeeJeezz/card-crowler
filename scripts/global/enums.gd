extends RefCounted
class_name Enums

enum CardSuit {
	CLUBS,
	DIAMONDS,
	HEARTS,
	SPADES,
}

enum CardValue {
	TWO = 2,
	THREE = 3,
	FOUR = 4,
	FIVE = 5,
	SIX = 6,
	SEVEN = 7,
	EIGHT = 8,
	NINE = 9,
	TEN = 10,
	JACK = 11,
	QUEEN = 12,
	KING = 13,
	ACE = 14,
}

const SUIT_CARD_TITLE_MAP: Dictionary[CardSuit, String] = {
	CardSuit.CLUBS: "{value} of [color=black]Clubs[/color]",
	CardSuit.SPADES: "{value} of [color=black]Spades[/color]",
	CardSuit.HEARTS: "{value} of [color=red]Hearts[/color]",
	CardSuit.DIAMONDS: "{value} of [color=red]Diamonds[/color]",
}

const SUIT_CARD_DESCRIPTION_MAP: Dictionary[CardSuit, String] = {
	CardSuit.CLUBS: "Deals [color=red]{value} damage[/color] to [color=green]Player[/color]",
	CardSuit.SPADES: "Deals [color=red]{value} damage[/color] to [color=green]Player[/color]",
	CardSuit.HEARTS: "Heals [color=green]{value} HP[/color] to [color=green]Player[/color]",
	CardSuit.DIAMONDS: "Heals [color=green]{value} HP[/color] to [color=green]Player[/color]",
}
