extends Node2D


@onready var fps_label: Label = %FpsLabel


func _process(_delta: float) -> void:
	# Lightweight runtime sanity check UI.
	fps_label.text = "myfirstgame  |  FPS: %d" % Engine.get_frames_per_second()

