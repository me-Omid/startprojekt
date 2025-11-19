extends TileMapLayer

const COIN = preload("res://Assets/Entities/Coin/Coin.tscn")

func _ready() -> void:
	var cells = get_used_cells()
	for cellPosition in cells:
		var coin = COIN.instantiate()
		coin.position = cellPosition
		coin.position *= 16
		add_child(coin, false)
		set_cell(cellPosition, -1)
