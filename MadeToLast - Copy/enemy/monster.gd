extends CharacterBody2D

@export var speed : float = 40.0
var health: int = 10

var target = null
var bodyInAttackZone = false

func _physics_process(delta):
	#If target has been set, but they're not close enough to attack yet, move towards them
	if target && !bodyInAttackZone:
		velocity = position.direction_to(target.position) * speed
		move_and_slide()
		
	
#If player or npc (who is on the same collision lvl as enemy) gets inside detection area
func _on_detection_area_body_entered(body):
	if body.name != "Monster":
		target = body
		print(body.name + " detected")

func _on_detection_area_body_exited(body):
	target = null

func _on_attack_area_body_entered(body):
	bodyInAttackZone = true
	
	if body.name != "Monster":
		print(body.name + " attacked!")

func _on_attack_area_body_exited(body):
	bodyInAttackZone = false
