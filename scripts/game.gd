extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var beetle: CharacterBody2D = $Beetels/Beetle


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player.hr_1.is_colliding() or player.hr_2.is_colliding() or player.hr_3.is_colliding() or player.hr_4.is_colliding() or player.hr_5.is_colliding() or player.hr_6.is_colliding() or player.hr_7.is_colliding():
		beetle.visiblity = true
