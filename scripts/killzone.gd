extends Area2D

@onready var timer = $Timer

func _on_body_entered(body: Node2D):
	if body.name == "player":
		print("You died!")
		# 避免重复启动计时器
		timer.start()
		 
func _on_timer_timeout():
	get_tree().reload_current_scene() # Replace with function body.
