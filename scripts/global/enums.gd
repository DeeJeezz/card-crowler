extends RefCounted
class_name Enums

enum CardSuit {
	CLUBS,
	DIAMONDS,
	HEARTS,
	SPADES,
}

enum CardRank {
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
	CardSuit.CLUBS: "{rank} of [color=black]Clubs[/color]",
	CardSuit.SPADES: "{rank} of [color=black]Spades[/color]",
	CardSuit.HEARTS: "{rank} of [color=red]Hearts[/color]",
	CardSuit.DIAMONDS: "{rank} of [color=red]Diamonds[/color]",
}

const SUIT_CARD_DESCRIPTION_MAP: Dictionary[CardSuit, String] = {
	CardSuit.CLUBS: "Deals [color=red]{rank} damage[/color] to [color=green]Player[/color]",
	CardSuit.SPADES: "Deals [color=red]{rank} damage[/color] to [color=green]Player[/color]",
	CardSuit.HEARTS: "Heals [color=green]{rank} HP[/color] to [color=green]Player[/color]",
	CardSuit.DIAMONDS: "Heals [color=green]{rank} HP[/color] to [color=green]Player[/color]",
}
