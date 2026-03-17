extends Node

@export var animation_value: float = 0.0

const MAX_STOPS = 2.0
const REFERENCE_LUMINANCE = 203.0
@onready var max_value: Label = $max_value

func _ready() -> void:
	DisplayServer.window_set_hdr_output_reference_luminance(REFERENCE_LUMINANCE)
	DisplayServer.window_set_hdr_output_max_luminance(DisplayServer.window_get_hdr_output_current_reference_luminance())

func _process(_delta: float) -> void:
	var reference_luminance: float = DisplayServer.window_get_hdr_output_current_reference_luminance()
	DisplayServer.window_set_hdr_output_max_luminance(reference_luminance * pow(2.0, animation_value * MAX_STOPS))
	var output_max_value := get_window().get_output_max_linear_value()
	max_value.text = "Max value: %.2f" % output_max_value

func _input(event: InputEvent) -> void:
	if event.is_action("screenshot"):
		var image: Image = get_window().get_texture().get_image()
		image.save_exr("screenshot.exr")
		
