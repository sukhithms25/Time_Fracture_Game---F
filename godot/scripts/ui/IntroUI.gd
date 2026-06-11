## IntroUI.gd
## Full-screen intro text sequence.
## Shows 3 screens, then frees itself and sets the first objective.
extends CanvasLayer

@onready var background: ColorRect = $Background
@onready var label: Label = $Label

const FADE_TIME := 0.5

func _ready() -> void:
	# Lock player input during intro
	get_tree().paused = false
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

	# Disable timeline switching during intro
	if TimelineManager:
		TimelineManager.disable_switching()

	# Start the sequence
	await _run_intro()

func _run_intro() -> void:
	await show_text("TEMPORAL RESEARCH FACILITY\n\nSECTOR 7", 2.0)
	await show_text("SYSTEM FAILURE", 2.0)
	await show_text("DO NOT TRUST THE GHOST", 3.0)

	# Enable timeline switching after intro
	if TimelineManager:
		TimelineManager.enable_switching()

	# Set first objective
	if ObjectiveManager:
		ObjectiveManager.set_objective("Explore the corridor")

	# Remove intro overlay
	queue_free()

func show_text(text_data: String, time: float) -> void:
	label.text = text_data
	label.modulate.a = 0.0
	background.modulate.a = 1.0

	# Fade in
	var tween_in := create_tween()
	tween_in.tween_property(label, "modulate:a", 1.0, FADE_TIME)
	await tween_in.finished

	# Hold
	await get_tree().create_timer(time).timeout

	# Fade out
	var tween_out := create_tween()
	tween_out.tween_property(label, "modulate:a", 0.0, FADE_TIME)
	await tween_out.finished
