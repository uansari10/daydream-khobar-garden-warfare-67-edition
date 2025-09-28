extends Node2D

func _ready():
	$Rose.pressed.connect(_on_rose_pressed)
func _on_rose_pressed():
	Global.selected_character = "Rose"
	get_tree().change_scene_to_file("res://archetype select.tscn")

func _on_sunflower_pressed():
	Global.selected_character = "Sunflower"
	get_tree().change_scene_to_file("res://archetype select.tscn")
