extends Area2D

var speed = 400
var direction = 1 

func _physics_process(delta):
	position.x += speed * direction * delta

func _on_body_entered(body):
	if body.is_in_group("beetle"):
		body.take_damage(25) 
	queue_free()

func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free() 
