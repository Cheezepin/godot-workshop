extends CanvasLayer

var toLevel : NodePath = NodePath("")

@export var speed : float = 1.0

@export var rect : ColorRect
var shader : ShaderMaterial
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	shader = rect.material

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(toLevel):
		var progress : float = shader.get_shader_parameter("value");
		progress += delta * speed;
		shader.set_shader_parameter("value", progress)
		if(progress > 1.0 && get_tree().current_scene.get_path() != toLevel):
			get_tree().change_scene_to_file(toLevel)
		if(progress > 2.0):
			shader.set_shader_parameter("value", 0)
			toLevel = NodePath("")

func transitionToLevel(l : String) -> void:
	toLevel = l
