@tool
extends EditorScript
class_name CardResourceGeneratorScript
## Script for generating [Card] resources in [i]resources[/i] folder.

const RESOURCES_FOLDER: String = "res://resources/data/cards/"
const SPRITES_FOLDER: String = "res://assets/sprites/card_set/"
const SPRITE_FILE_PATH_MASK: String = "{rank}-{suit}.png"
const RESOURCE_FILE_PATH_MASK: String = "{rank}_{suit}.tres"


func _run() -> void:
	EditorInterface.get_resource_filesystem().scan()
	for suit: String in Enums.CardSuit.keys():
		for rank: int in Enums.CardRank.values():
			var rank_name: String
			if rank > 10:
				rank_name = str(Enums.CardRank.find_key(rank))[0]
			else:
				rank_name = str(rank)

			var resource_path: String = RESOURCES_FOLDER.path_join(
				suit
				.to_lower()
				.path_join(
					RESOURCE_FILE_PATH_MASK.format({ "rank": rank_name, "suit": suit.to_lower() })
				)
			)
			if FileAccess.file_exists(resource_path):
				push_warning("Card already exists: %s" % resource_path)
				continue

			var card: Card = Card.new()
			card.suit = Enums.CardSuit.get(suit)
			card.rank = Enums.CardRank.get(Enums.CardRank.find_key(rank))

			var sprite_name: String = SPRITE_FILE_PATH_MASK.format(
				{ "rank": rank_name, "suit": suit.to_lower().capitalize() }
			)
			var card_texture: Texture2D = load(
				SPRITES_FOLDER.path_join(suit.to_lower().path_join(sprite_name))
			) as Texture2D
			if card_texture == null:
				push_error("Failed to load texture: %s" % sprite_name)
				return

			card.texture = card_texture

			var error: Error = ResourceSaver.save(card, resource_path)
			if error != OK:
				push_error("Failed to save card resource: %s" % error_string(error))
				return

			EditorInterface.get_resource_filesystem().scan()
			print("Card successfully created: %s - %s" % [card.rank, card.suit])
