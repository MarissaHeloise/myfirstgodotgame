extends Area2D

@onready var timer = $Timer

func _on_body_entered(body: Node2D):
	if body.name == "player":
		print("You died!")
		# 避免重复启动计时器
		Engine.time_scale = 0.5
		body.get_node("CollisionShape2D").queue_free()
		timer.start()
		 
func _on_timer_timeout():
	Engine.time_scale = 1
	get_tree().reload_current_scene() # Replace with function body.
