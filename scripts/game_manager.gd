extends Node

var player_score = 0

@onready var score_label = $score_label

func add_score(points):
	player_score += points
	score_label.text = "You've collected " + str(player_score) + " coins!"
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
