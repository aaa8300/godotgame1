extends RigidBody2D

var player  
var speed = 100 
var direction = -1 
var is_in_view = false  

func _ready():

	var visibility = $VisibleOnScreenNotifier2D
	visibility.screen_exited.connect(_on_screen_exited)
	visibility.screen_entered.connect(_on_screen_entered)


	self.angular_velocity = 0


func _on_screen_entered():
	
	is_in_view = true
	print("Fish is in view")

func _on_screen_exited():
	
	is_in_view = false
	print("Fish is out of view")

func _physics_process(delta: float) -> void:
	if is_in_view:
		linear_velocity.x = speed * direction
		angular_velocity = 0
	else:
		linear_velocity.x = 0
		angular_velocity = 0

func _on_area_2d_body_entered(body):
	if body.is_in_group("player"):  
		var y_delta = position.y - body.position.y  
		
		if y_delta > 30: 
			print("Destroy enemy")
			queue_free() 
			AudioController.play_stomp()
			body.jump() 
		else:  
			print("Player hit! Decrease health")
			AudioController.play_bump()
			body.decrease_health() 
			
			
			var x_delta = body.position.x - position.x
			if x_delta > 0:
				body.jump_slide(500)  
			else:
				body.jump_slide(-500)  
