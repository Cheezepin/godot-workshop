extends ProgressBar


# Called when the node enters the scene tree for the first time.
var p : CharacterBody2D
func _ready() -> void:
	p = get_tree().current_scene.find_child("Player")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(p):
		value = p.health
