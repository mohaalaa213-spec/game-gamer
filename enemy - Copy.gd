extends CharacterBody2D

var speed =100
var gravity =12
var dir =-1

func _physics_process(delta):
	
	
	if is_on_wall() or not $RayCast2D.is_colliding():
		dir *= -1
		pass
		
		
		
		
	velocity.x = speed * dir
	if not is_on_floor():
		velocity.y =gravity
		
	move_and_slide()
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		get_tree().reload_current_scene()
	pass # Replace with function bod
	
	


func _on_die_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		queue_free()
	pass # Replace with function body.
