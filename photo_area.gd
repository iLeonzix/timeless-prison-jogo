extends Area3D

var player_near := false
var choice_made := false
@onready var prompt_label: Label3D = $PromptLabel
@onready var visual: MeshInstance3D = $Visual
@onready var dialogue_label: Label = $"../UI/DialogueLabel"
@onready var choice_box: VBoxContainer = $"../UI/ChoiceBox"
@onready var choice_keep: Button = $"../UI/ChoiceBox/ChoiceKeep"
@onready var choice_leave: Button = $"../UI/ChoiceBox/ChoiceLeave"

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	choice_keep.pressed.connect(_on_choice_keep)
	choice_leave.pressed.connect(_on_choice_leave)

func _on_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		player_near = true
		if not choice_made:
			prompt_label.visible = true

func _on_body_exited(body: Node3D) -> void:
	if body.name == "Player":
		player_near = false
		prompt_label.visible = false
		dialogue_label.visible = false
		choice_box.visible = false

func _unhandled_input(event: InputEvent) -> void:
	if player_near and not choice_made and event.is_action_pressed("interact"):
		dialogue_label.text = "Você examinou a foto. Alguém que você ainda não conhece sorri nela."
		dialogue_label.visible = true
		choice_box.visible = true
		prompt_label.visible = false

func _on_choice_keep() -> void:
	choice_made = true
	choice_box.visible = false
	visual.visible = false
	dialogue_label.text = "Você guardou a foto no bolso. Ela pesa mais do que deveria."

func _on_choice_leave() -> void:
	choice_made = true
	choice_box.visible = false
	dialogue_label.text = "Você deixou a foto onde estava. Algumas coisas não são suas para carregar."
