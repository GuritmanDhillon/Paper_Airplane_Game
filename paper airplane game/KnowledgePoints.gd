extends Label

var iqpoints = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	text = "Knowledge Points:" + str(iqpoints)

func add_number():
	iqpoints += 1
