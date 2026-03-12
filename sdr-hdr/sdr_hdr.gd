extends Node

@export var animation_value: float = 0.0

const MAX_STOPS = 2.0
const REFERENCE_LUMINANCE = 50.0
@onready var max_value: Label = $max_value

func _ready() -> void:
	DisplayServer.window_set_hdr_output_reference_luminance(REFERENCE_LUMINANCE)
	DisplayServer.window_set_hdr_output_max_luminance(REFERENCE_LUMINANCE)

func _process(_delta: float) -> void:
	DisplayServer.window_set_hdr_output_max_luminance(REFERENCE_LUMINANCE * pow(2.0, animation_value * MAX_STOPS))
	var output_max_value := get_window().get_output_max_linear_value()
	max_value.text = "Max value: %.2f" % output_max_value
