extends CharacterBody2D

var speed = 200
var coin = 0
@onready var label_coin = $CanvasLayer/Label

func _physics_process(delta):
	
	label_coin.text = str(NewScript.coin)
	
	move_and_slide()
	
	if Input.is_action_pressed("left"):
		velocity.x =-speed
	elif Input.is_action_pressed("right"):
		velocity.x =speed
	else :
		velocity.x=0
	
	if not is_on_floor():
		velocity.y+=12
	
	if Input.is_action_just_pressed("jump"):
		velocity.y =-200
	
	

	
	pass
