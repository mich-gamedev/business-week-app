extends Control

@onready var portrait: Control = $Portrait
@onready var landscape: Control = $Landscape


func _physics_process(delta: float) -> void:
	var is_landscape := get_window().size.x > get_window().size.y
	portrait.visible = !is_landscape
	landscape.visible = is_landscape
