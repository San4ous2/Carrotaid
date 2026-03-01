extends Control
@onready var level_1: Button = $VBoxContainer/level_1
@onready var level_2: Button = $VBoxContainer/level_2
@onready var level_3: Button = $VBoxContainer/level_3

var photo_1 = preload("res://assets/menus/menu1.png")
var photo_2 = preload("res://assets/menus/menu2.png")
var photo_3 = preload("res://assets/menus/menu3.png")
@onready var bg: TextureRect = $bg



func _ready():
	if Global.unlocked_levels >= 2:
		level_2.disabled = false
		bg.texture = photo_2	
		
	else:
		level_2.disabled = true
		 
	if Global.unlocked_levels >= 3:	
		level_3.disabled = false
		bg.texture = photo_3
	else:
		level_3.disabled = true
		
	
func _on_level_1_pressed():
	get_tree().change_scene_to_file("res://scenes/LVL1.tscn")

func _on_level_2_pressed():
	
	get_tree().change_scene_to_file("res://scenes/LVL2.tscn")

func _on_level_3_pressed():
	get_tree().change_scene_to_file("res://scenes/LVL3.tscn")
