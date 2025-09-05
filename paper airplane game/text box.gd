extends StaticBody2D

var iq = false
static var iqvalue = 0
signal add_number

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_area_2d_body_shape_entered(body_rid, body, body_shape_index, local_shape_index):
	if (body.name == "Plane"):
		$AudioStreamPlayer.play()
		var done = false
		
		if (!iq):
			add_number.emit()
			iqvalue += 1
			get_parent().get_parent().get_node("Plane/Camera2D/CanvasLayer/KnowledgePoints").text = "Knowledge Points: " + str(iqvalue) + "/20"
			get_parent().get_parent().get_node("Plane").points = iqvalue
			iq = true
			emit_signal("add_number")
		
		
		if !done:
			if ($TextEdit == null):
				if ($TextureRect.visible == false):
					$TextureRect.visible = true
					done = true
				else:
					$TextureRect.visible = false
					done = true
		if !done:
			if ($TextureRect == null):
				if ($TextEdit.visible == false):
					$TextEdit.visible = true
					done = true
				else:
					$TextEdit.visible = false
					done = true
				
		if !done:
			if ($TextEdit.visible == false and $TextureRect.visible == false):
				$TextEdit.visible = true
				$TextureRect.visible = false
			elif ($TextEdit.visible == true):
				$TextEdit.visible = false
				$TextureRect.visible = true
			else:
				$TextureRect.visible = false


func _on_audio_stream_player_finished():
	$AudioStreamPlayer.stop()


func _on_exit_gate_body_shape_entered(body_rid, body, body_shape_index, local_shape_index):
	pass # Replace with function body.
