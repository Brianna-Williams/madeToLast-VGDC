extends CharacterBody2D

@onready var _animated_sprite = $AnimatedSprite2D
@export var speed : float = 100.0
var health: int = 3

func _physics_process(delta):
	_animated_sprite.play("Idle")
	
	# Get the input direction
	var input_direction = Vector2(
		Input.get_action_strength("right") - Input.get_action_strength("left"),
		Input.get_action_strength("down") - Input.get_action_strength("up")).normalized()
	
		
	#Increase velocity if running
	if Input.is_action_pressed("run"):
		velocity = input_direction * speed * 2
	else:
		velocity = input_direction * speed
	
	move_and_slide()
	
#=========================================[Unrelated Stuff]=========================================
func _process(delta):
	pass

#func _on_area_2d_area_entered(area):
	#print("Player hit!")
	#plrHealth -= 1
	#if (plrHealth <= 0):
		#print("Player Dead!")
		#get_tree().change_scene_to_file("res://MainMenu.tscn")
