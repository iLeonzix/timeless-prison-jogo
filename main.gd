extends Node3D

var in_1982 := false
@onready var sun: DirectionalLight3D = $DirectionalLight3D
@onready var world_env: WorldEnvironment = $WorldEnvironment
@onready var poster: MeshInstance3D = $Poster
@onready var window: MeshInstance3D = $Window
@onready var photo_area: Area3D = $PhotoArea
@onready var era_label: Label = $UI/EraLabel
@onready var dialogue_label: Label = $UI/DialogueLabel
@onready var choice_box: VBoxContainer = $UI/ChoiceBox
@onready var bed_2026: StaticBody3D = $Bed2026
@onready var rug_2026: MeshInstance3D = $Rug2026
@onready var desk_2026: StaticBody3D = $Desk2026
@onready var bed_1982: StaticBody3D = $Bed1982
@onready var rug_1982: MeshInstance3D = $Rug1982
@onready var desk_1982: StaticBody3D = $Desk1982
var window_material: StandardMaterial3D

func _ready() -> void:
	world_env.environment = world_env.environment.duplicate()
	window_material = window.get_active_material(0).duplicate()
	window.set_surface_override_material(0, window_material)
	apply_era()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("time_travel"):
		in_1982 = not in_1982
		apply_era()

func set_active(node: Node3D, active: bool) -> void:
	node.visible = active
	node.process_mode = Node.PROCESS_MODE_INHERIT if active else Node.PROCESS_MODE_DISABLED

func apply_era() -> void:
	photo_area.visible = not in_1982
	photo_area.monitoring = not in_1982
	choice_box.visible = false
	set_active(bed_2026, not in_1982)
	set_active(rug_2026, not in_1982)
	set_active(desk_2026, not in_1982)
	set_active(bed_1982, in_1982)
	set_active(rug_1982, in_1982)
	set_active(desk_1982, in_1982)
	if in_1982:
		era_label.text = "1982"
		sun.light_color = Color("ffb36b")
		sun.light_energy = 0.75
		sun.rotation_degrees = Vector3(-25, -65, 0)
		world_env.environment.background_color = Color("5a3d33")
		world_env.environment.ambient_light_color = Color("8a6a55")
		poster.visible = false
		window_material.albedo_color = Color("ffcf8a")
		window_material.emission = Color("ffcf8a")
		dialogue_label.text = "O mesmo quarto. Quarenta e quatro anos antes."
		dialogue_label.visible = true
	else:
		era_label.text = "2026"
		sun.light_color = Color("ffd9a0")
		sun.light_energy = 1.0
		sun.rotation_degrees = Vector3(-35, -40, 0)
		world_env.environment.background_color = Color("3a4656")
		world_env.environment.ambient_light_color = Color("7a8aa0")
		poster.visible = true
		window_material.albedo_color = Color("ffe6b0")
		window_material.emission = Color("ffe6b0")
		dialogue_label.text = "De volta. O pôster voltou com você."
		dialogue_label.visible = true
