extends Node2D

var CameraOn = false
# Called when the node enters the scene tree for the first time.
func _ready():
	$text/WinText.visible = false
	$Camera2D/CPUParticles2D.emitting = true
	$text/WithHelp.visible = false
	$Button.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if CameraOn and $Camera2D.position.y <= 3200:
		$Camera2D.position.y += 2


func _on_title_timer_timeout():
	$text/WinText.visible = true


func _on_help_timer_timeout():
	$text/WithHelp.visible = true


func _on_timer_timeout():
	CameraOn = true


func _on_timer_2_timeout():
	$Button.visible = true


func _on_button_pressed():
	get_tree().quit()
