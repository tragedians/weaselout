extends CharacterBody2D

func _on_Area2D_body_entered(body):
	if body.name == "player":
		body.take_damage(1)
