## Door.gd
## A door that is REMOVED (invisible + disabled) in a specific timeline.
## In PAST: door exists, blocks the player.
## In FUTURE: door is gone, player can pass.
extends Node3D

## Which timeline makes the door DISAPPEAR.
@export_enum("PAST", "FUTURE") var open_in_timeline: String = "FUTURE"

func _ready() -> void:
	if TimelineManager:
		TimelineManager.timeline_changed.connect(_on_timeline_changed)
		# Apply immediately on spawn
		_on_timeline_changed(TimelineManager.current_timeline)

func _on_timeline_changed(new_timeline: int) -> void:
	var should_open: bool = false

	if open_in_timeline == "FUTURE":
		should_open = (new_timeline == TimelineManager.Timeline.FUTURE)
	else:
		should_open = (new_timeline == TimelineManager.Timeline.PAST)

	if should_open:
		# Door is OPEN — remove it entirely
		visible = false
		process_mode = Node.PROCESS_MODE_DISABLED
	else:
		# Door is CLOSED — solid, blocks player
		visible = true
		process_mode = Node.PROCESS_MODE_INHERIT
