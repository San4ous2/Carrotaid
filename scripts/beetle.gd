extends CharacterBody2D

const SPEED = 60
const DAMAGE = 34

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
var HP = 50
var can_damage = true
var is_hurting = false

func _ready():
	add_to_group("beetle")
	visible = false

func take_damage(amount):
	HP -= amount
	
	is_hurting = true
	
	animated_sprite.play("damage")
	await animated_sprite.animation_finished
	
	print ("Beetles HP" , HP)
	if HP <= 0:
		die()
	else:
		is_hurting = false
	

func die():
	queue_free()
	
func _physics_process(delta):
	if HP <= 0 or is_hurting: 
		return

	var player = get_tree().get_first_node_in_group("player")
	
	var direction_to_player = (player.global_position - global_position).normalized()
	
	velocity = direction_to_player * SPEED
	move_and_slide()
	
	if velocity.x > 0:
		animated_sprite.flip_h = false
	elif velocity.x < 0:
		animated_sprite.flip_h = true
	var lefcol = ray_cast_left.get_collider()
	var rigcol = ray_cast_right.get_collider()
	if(lefcol != null or rigcol != null):
		if (ray_cast_right.is_colliding() or ray_cast_left.is_colliding()):	
				if(can_damage == true):
					animated_sprite.play("attack")
					player.take_damage(DAMAGE)
					can_damage = false
					await get_tree().create_timer(2).timeout
					can_damage = true
		else:
			animated_sprite.play("move")
		
