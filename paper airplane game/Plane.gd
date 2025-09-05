extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -600.0

@export var points = 0

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")



func _physics_process(delta):
	# Add the gravity.
	
	if (position.y >= 2000):
		position.y = 200
		position.x = 400
	if not is_on_floor():
		velocity.y += gravity * delta
	

	# Handle jump.
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
		

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	if (Input.is_action_just_pressed("ui_left") and $Sprite2D.flip_h == false):
		$Sprite2D.flip_h = true
		
	
	if (Input.is_action_just_pressed("ui_right") and $Sprite2D.flip_h == true):
		$Sprite2D.flip_h = false
		

	move_and_slide()


func _on_area_2d_body_shape_entered(body_rid, body, body_shape_index, local_shape_index):
	if (body.name == "Plane"):
		position = Vector2(1390, -940)
		


func _on_area_2d_2_body_shape_entered(body_rid, body, body_shape_index, local_shape_index):
	if (body.name == "Plane"):
		position = Vector2(240, -1760)


func _on_exit_gate_body_shape_entered(body_rid, body, body_shape_index, local_shape_index):
	if (points == 20):
		get_tree().change_scene_to_file("res://win screen.tscn")
	else:
		get_parent().get_node("Exit gate/Label").visible = true
		get_parent().get_node("Exit gate/Timer").start()


func _on_timer_timeout():
	get_parent().get_node("Exit gate/Label").visible = false
