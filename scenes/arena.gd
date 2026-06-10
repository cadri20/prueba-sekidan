extends Node

const TILE_SIZE: int = 32

@onready var floor_layer: TileMapLayer = get_node_or_null("../Floor")
@onready var walls_layer: TileMapLayer = get_node_or_null("../Walls")

var _floor_tileset: TileSet
var _wall_tileset: TileSet

func _ready() -> void:
	_setup_tilesets()
	_setup_map()

func _setup_tilesets() -> void:
	var floor_image: Image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	floor_image.fill(Color(0.32, 0.32, 0.35, 1.0))
	var floor_tex: ImageTexture = ImageTexture.create_from_image(floor_image)

	var wall_image: Image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	wall_image.fill(Color(0.45, 0.30, 0.18, 1.0))
	var wall_tex: ImageTexture = ImageTexture.create_from_image(wall_image)

	_floor_tileset = TileSet.new()
	_floor_tileset.tile_size = Vector2i(TILE_SIZE, TILE_SIZE)
	var floor_source: TileSetAtlasSource = TileSetAtlasSource.new()
	floor_source.texture = floor_tex
	floor_source.texture_region_size = Vector2i(TILE_SIZE, TILE_SIZE)
	floor_source.create_tile(Vector2i(0, 0))
	_floor_tileset.add_source(floor_source)

	_wall_tileset = TileSet.new()
	_wall_tileset.tile_size = Vector2i(TILE_SIZE, TILE_SIZE)
	var wall_source: TileSetAtlasSource = TileSetAtlasSource.new()
	wall_source.texture = wall_tex
	wall_source.texture_region_size = Vector2i(TILE_SIZE, TILE_SIZE)
	wall_source.create_tile(Vector2i(0, 0))
	_wall_tileset.add_source(wall_source)

func _setup_map() -> void:
	if floor_layer:
		floor_layer.tile_set = _floor_tileset
	if walls_layer:
		walls_layer.tile_set = _wall_tileset

	var map_width: int = 40
	var map_height: int = 23

	for x in range(map_width):
		for y in range(map_height):
			if x == 0 or x == map_width - 1 or y == 0 or y == map_height - 1:
				if walls_layer:
					walls_layer.set_cell(Vector2i(x, y), 0, Vector2i(0, 0))
			else:
				if floor_layer:
					floor_layer.set_cell(Vector2i(x, y), 0, Vector2i(0, 0))

	var obstacles: Array[Vector2i] = [
		Vector2i(5, 5), Vector2i(6, 5), Vector2i(7, 5),
		Vector2i(15, 10), Vector2i(16, 10), Vector2i(17, 10), Vector2i(18, 10),
		Vector2i(10, 15), Vector2i(11, 15),
		Vector2i(25, 5), Vector2i(26, 5),
		Vector2i(30, 12), Vector2i(30, 13), Vector2i(30, 14),
		Vector2i(5, 18), Vector2i(6, 18),
		Vector2i(20, 18), Vector2i(21, 18), Vector2i(22, 18),
		Vector2i(12, 8), Vector2i(13, 8),
	]
	for obs in obstacles:
		if walls_layer:
			walls_layer.set_cell(obs, 0, Vector2i(0, 0))
		if floor_layer:
			floor_layer.set_cell(obs, 0, Vector2i(0, 0))
