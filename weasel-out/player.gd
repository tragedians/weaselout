class_name Player
extends CharacterBody2D

const SPEED = 130.0
const JUMP_VELOCITY = -360.0

@onready var anim = $Sprite2D
var contador =  0


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")

	if direction != 0:
		velocity.x = direction * SPEED

		if is_on_floor():
			if direction < 0:
				anim.play("run left")
			else:
				anim.play("run right")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if not is_on_floor():
		if direction < 0:
			anim.play("jump left")
		elif direction > 0:
			anim.play("jump right")
		else:
			pass

	move_and_slide()
	$presuntos.text = str(contador); 


func _on_presuntao_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://tela de menu/cenas do menu/menu.tscn")
