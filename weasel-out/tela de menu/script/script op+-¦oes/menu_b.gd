extends HBoxContainer 

@onready var arrowleft = $arrowleft
@onready var arrowright = $arrowright
@onready var button = $Button
@onready var brilho = $brilho
@onready var anim = $AnimationPlayer

func _ready():
	arrowleft.visible = false
	arrowright.visible = false
	brilho.visible = false  # começa invisível

	button.mouse_entered.connect(_on_mouse_entered)
	button.mouse_exited.connect(_on_mouse_exited)
	button.pressed.connect(_on_pressed)

func _on_mouse_entered():
	arrowleft.visible = true
	arrowright.visible = true

func _on_mouse_exited():
	arrowleft.visible = false
	arrowright.visible = false

func _on_pressed():
	brilho.visible = true
	anim.play("brilho")  # esse é o nome da sua animação
	anim.animation_finished.connect(_on_anim_finished, CONNECT_ONE_SHOT)

func _on_anim_finished(anim_name: String):
	if anim_name == "brilho":
		get_tree().change_scene_to_file("res://tela de menu/cenas do menu/menu.tscn")
