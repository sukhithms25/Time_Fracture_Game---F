## HUD.gd
## Displays current objective and timeline state.
extends CanvasLayer

@onready var objective_label: Label = $ObjectivePanel/ObjectiveLabel
@onready var timeline_label: Label = $TimelinePanel/TimelineLabel

func _ready() -> void:
	# Connect to ObjectiveManager
	if ObjectiveManager:
		ObjectiveManager.objective_changed.connect(_on_objective_changed)
		if ObjectiveManager.current_objective != "":
			_on_objective_changed(ObjectiveManager.current_objective)

	# Connect to TimelineManager
	if TimelineManager:
		TimelineManager.timeline_changed.connect(_on_timeline_changed)
		_update_timeline_display(TimelineManager.current_timeline)

func _on_objective_changed(text: String) -> void:
	objective_label.text = "OBJECTIVE\n" + text
	# Flash effect
	var tween := create_tween()
	objective_label.modulate = Color(1.0, 0.9, 0.3, 1.0)
	tween.tween_property(objective_label, "modulate", Color.WHITE, 1.0)

func _on_timeline_changed(new_timeline: int) -> void:
	_update_timeline_display(new_timeline)

func _update_timeline_display(timeline: int) -> void:
	match timeline:
		TimelineManager.Timeline.PAST:
			timeline_label.text = "◆ PAST"
			timeline_label.add_theme_color_override("font_color", Color(1.0, 0.75, 0.3, 1.0))
		TimelineManager.Timeline.FUTURE:
			timeline_label.text = "◇ FUTURE"
			timeline_label.add_theme_color_override("font_color", Color(0.3, 0.6, 1.0, 1.0))
