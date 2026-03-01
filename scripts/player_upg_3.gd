extends CharacterBody2D

const SPEED = 130.0
const JUMP_VELOCITY = -300.0
const DAMAGE = 100

@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var attack_area: Area2D = $AttackArea
@export var projectile_scene: PackedScene = preload("res://scenes/carbullet.tscn")


@onready var beetle: CharacterBody2D = $Beetle
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var HP = 100
var is_hurt = false
var is_attacking = false
var dead = false

func take_damage(amount):
	if is_hurt or is_attacking:
		return
	is_attacking = false	
	HP -= amount
	is_hurt = true
	print("Players HP",HP)
	animated_sprite.play("damageg")
	if HP <= 0:
		await animated_sprite.animation_finished
		die()
	else:
		await get_tree().create_timer(2).timeout
		is_hurt = false

func die():
	dead = true
	is_hurt = true
	animated_sprite.play("deathg")
	animation_player.play("death")
	await animated_sprite.animation_finished
	get_tree().reload_current_scene()
	
	
	
func shoot():
	var bullet = projectile_scene.instantiate()
	bullet.global_position = global_position
	
	if animated_sprite.flip_h:
		bullet.direction = 1 
	else:
		bullet.direction = -1
		bullet.get_node("Sprite2D").flip_h = false
		
	get_tree().root.add_child(bullet)


func _ready():
	add_to_group("player")
	
func _physics_process(delta):
	var beetle = get_tree().get_first_node_in_group("beetle")
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	var direction := Input.get_axis("move_left", "move_right")
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	
	if direction > 0:
		animated_sprite.flip_h = true
		attack_area.scale.x = 1
	elif direction < 0:
		animated_sprite.flip_h = false
		attack_area.scale.x = -1
	
		
	
	if Input.is_action_just_pressed("attack") and !is_attacking :
		animated_sprite.play("attackg")
		shoot()
		

	
	if !is_attacking and !is_hurt :
		if is_on_floor():
			if direction == 0:
				animated_sprite.play("idleg")
			else:
				animated_sprite.play("run_jumpg")
		

	move_and_slide()


func _on_animated_sprite_2d_animation_finished():
	if animated_sprite.animation == "attackg" :
		is_attacking = false
	elif(animated_sprite.animation == "damageg" ):
		is_hurt = false
