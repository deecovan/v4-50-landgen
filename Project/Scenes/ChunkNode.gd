extends Node2D

var WorldSave: Node
var chunk_coords: Vector2
var chunk_data: Array
var coords

func _ready() -> void:
	WorldSave = $WorldSave
	
func start(start_coords):
	chunk_coords = start_coords
	$Label.text = str(start_coords)
	if WorldSave.loaded_coords.find(start_coords) == -1:
		WorldSave.add_chunk(start_coords)
		$ColorRect.modulate(add_color(0.3, 0.9))
	else:
		chunk_data = WorldSave.load_chunk(start_coords)
		$ColorRect.modulate(chunk_data[0])

func save():
	WorldSave.save_chunk(chunk_coords, chunk_data)
	queue_free()
	
func add_color(from, to) -> Color:
	var c = Color(
		randf_range(from, to), 
		randf_range(from, to), 
		randf_range(from, to))
	chunk_data.append(c)
	return c
