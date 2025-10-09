extends Control

@onready var portrait: Control = $Portrait
@onready var landscape: Control = $Landscape
@onready var landscape_buttons: VBoxContainer = %LandscapeButtons
@onready var portrait_buttons: HBoxContainer = %PortraitButtons
@onready var landscape_menus: MarginContainer = %LandscapeMenus
@onready var portrait_menus: MarginContainer = %PortraitMenus

func _ready() -> void:
	for i in landscape_buttons.get_children() + portrait_buttons.get_children():
		if i is Button:
			i.pressed.connect(_nav_pressed.bind(i.get_index()))
	for i in get_tree().get_nodes_in_group(&"shortcut_button"):
		if i is Button:
			i.pressed.connect(_shortcut_pressed.bind(i))

func _physics_process(delta: float) -> void:
	portrait.pivot_offset = portrait.size/2
	landscape.pivot_offset = landscape.size/2
	var is_landscape := get_window().size.x > get_window().size.y
	portrait.visible = !is_landscape
	landscape.visible = is_landscape

func _nav_pressed(idx: int) -> void:
	(landscape_buttons.get_child(idx) as Button).button_pressed = true
	(portrait_buttons.get_child(idx) as Button).button_pressed = true
	for i in landscape_menus.get_children() + portrait_menus.get_children():
		if i.get_index() != idx:
			i.visible = false
			i.propagate_call(&"make_invisible")
		else:
			i.visible = true
			i.propagate_call(&"make_invisible")
			i.propagate_call(&"fade_in")

func start_items():
	propagate_call(&"fade_in")

func _shortcut_pressed(btn: Button) -> void:
	var menus : Array[Container] = [landscape_menus, portrait_menus]
	for i in menus:
		var details := i.get_node("Details") as ScrollContainer
		if !details: return
		details.scroll_vertical = details.get_node("%" + btn.name).position.y
		_nav_pressed(1)
