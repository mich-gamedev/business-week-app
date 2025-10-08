extends Button

@export var control_to_hide: Control

var twn: Tween

func _pressed() -> void:
	if twn: return
	twn = create_tween().set_ease(Tween.EASE_OUT_IN).set_trans(Tween.TRANS_CUBIC)
	twn.tween_property(control_to_hide, ^"custom_minimum_size:y",  0.,    0.1)
	twn.tween_property(control_to_hide, ^"visible", false, 0. )
