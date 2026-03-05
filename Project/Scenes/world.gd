extends Node

const chunk_node = preload("res://Scenes/ChunkNode.tscn")
@export var player_path: NodePath
var player

@export var render_distance = 3
@export var chunk_size = 100
var current_chunk: Vector2
var previus_chunk: Vector2
var chunk_loaded = false
var navigation = false
var destination = 250

@onready var active_chunk = []
@onready var active_coords = []

func _ready() -> void:
	player = get_node(player_path)
	## continue 02:18s
