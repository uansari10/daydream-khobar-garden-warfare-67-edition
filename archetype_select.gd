extends Node

func _ready():
	$BerserkerButton.pressed.connect(_on_berserker)
	$TankButton.pressed.connect(_on_tank)
	$ScoutButton.pressed.connect(_on_scout)
	$LancerButton.pressed.connect(_on_long_reach)

func _on_berserker():
	Global.selected_archetype = Global.Archetype.BERSERKER
	_go_to_level()

func _on_tank():
	Global.selected_archetype = Global.Archetype.TANK
	_go_to_level()

func _on_scout():
	Global.selected_archetype = Global.Archetype.SCOUT
	_go_to_level()

func _on_long_reach():
	Global.selected_archetype = Global.Archetype.LANCER
	_go_to_level()

func _go_to_level():
	get_tree().change_scene_to_file("res://world_1.tscn")
