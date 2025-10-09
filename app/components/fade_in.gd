class_name FadeInControl extends Control

@export var fade_in_on_ready: bool
@export var start_invisible: bool = true

var twn: Tween

func _ready() -> void:
	if start_invisible: make_invisible.call_deferred()
	if fade_in_on_ready: fade_in()

func fade_in() -> void:
	await get_tree().create_timer(sqrt(global_position.x + global_position.y) / 80).timeout
	if twn: twn.kill()
	twn = create_tween()
	twn.tween_property(self, ^"modulate:a", 1., .33)
	await twn.finished

func fade_out() -> void:
	await get_tree().create_timer(sqrt(global_position.x + global_position.y) / 120).timeout
	if twn: twn.kill()
	twn = create_tween()
	twn.tween_property(self, ^"modulate:a", 0., .33)
	await twn.finished

func make_invisible() -> void:
	if twn: twn.kill()
	modulate.a = 0.
