extends Node2D

@export var player_start_position := Vector2(400, 300)
var player: Player = null   # now this works

func _ready():
	var scene: PackedScene = preload("res://Player.tscn")
	player = scene.instantiate() as Player
	add_child(player)
	
	player.position = Vector2(-310, 157)
	
	# Debug
	print("Player spawned at: ", player.position)
