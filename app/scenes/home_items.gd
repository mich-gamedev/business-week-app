extends Control

@onready var welcome_text: Label = %WelcomeText

const GREETINGS = [
	"Welcome",
	"Greetings",
	"Hello",
]

func _ready() -> void:
	welcome_text.text = "%s, Guest1234" % GREETINGS.pick_random()
