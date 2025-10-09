extends Control

@onready var portrait: Control = $Portrait
@onready var landscape: Control = $Landscape
@onready var landscape_buttons: VBoxContainer = %LandscapeButtons
@onready var portrait_buttons: HBoxContainer = %PortraitButtons

func _ready() -> void:
	for i in landscape_buttons.get_children() + portrait_buttons.get_children():
		if i is Button:
			i.pressed.connect(_nav_pressed.bind(i))

func _physics_process(delta: float) -> void:
	portrait.pivot_offset = portrait.size/2
	landscape.pivot_offset = landscape.size/2
	var is_landscape := get_window().size.x > get_window().size.y
	portrait.visible = !is_landscape
	landscape.visible = is_landscape

func _nav_pressed(i: Button) -> void:
	(landscape_buttons.get_child(i.get_index()) as Button).button_pressed = true
	(portrait_buttons.get_child(i.get_index()) as Button).button_pressed = true

func start_items():
	propagate_call(&"fade_in")
