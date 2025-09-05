extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -190.0
var lives = 3  
var is_jumping = false

@export var hearts: Array[Node]

func _ready():

	AudioController.play_music()


func _physics_process(delta: float) -> void:

	if not is_on_floor():
		velocity += get_gravity() * delta


	if Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY
		

	if Input.is_action_pressed("down"):
		velocity.y += SPEED/50

	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	



func decrease_health():
	lives -= 1
	print("Lives left: ", lives)
	update_hearts() 

	if lives <= 0:
		AudioController.play_die()
		reload_level()  


func update_hearts():
	for i in range(hearts.size()):
		if i < lives:
			hearts[i].show()  
		else:
			hearts[i].hide()  
			


func reload_level():
	
	get_tree().reload_current_scene()  


func jump():
	if not is_jumping:
		velocity.y = JUMP_VELOCITY
		is_jumping = true


func jump_slide(x_velocity: float):
	velocity.y = JUMP_VELOCITY 
	velocity.x = x_velocity  



func win_game():
	AudioController.play_win() 
	
	print("You win!")
	
	
