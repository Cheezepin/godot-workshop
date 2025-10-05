extends Control


# Called when the node enters the scene tree for the first time.

var startButton : Button
var quitButton : Button

func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.

func startGame() -> void:
	Transitions.transitionToLevel("res://scenes/grass_scene.tscn");

func quitGame() -> void:
	get_tree().quit()
