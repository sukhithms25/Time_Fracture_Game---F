## TimelineObject.gd
## Attach this script (or extend it) on any Node3D that should react to
## timeline switches.  Override _on_switch_to_past() / _on_switch_to_future()
## in child scripts to define custom behaviour.
##
## Usage:
##   - Attach directly and configure exports in the inspector, OR
##   - Extend this class and override the virtual methods.
class_name TimelineObject
extends Node3D

## ─── Exports ────────────────────────────────────────────────────────────────────

## Which timeline this object is VISIBLE in.  "BOTH" means always visible.
@export_enum("PAST", "FUTURE", "BOTH") var visible_in_timeline: String = "BOTH"

## Optional: a second mesh / child node to show in the OTHER timeline.
## If set, the object swaps between itself and this alternate representation.
@export var alternate_node_path: NodePath = ""

## ─── Internal ───────────────────────────────────────────────────────────────────
var _alternate_node: Node3D = null

## ─── Lifecycle ──────────────────────────────────────────────────────────────────
func _ready() -> void:
	# Resolve alternate node
	if not alternate_node_path.is_empty():
		_alternate_node = get_node_or_null(alternate_node_path)

	# Connect to the TimelineManager signal
	if TimelineManager:
		TimelineManager.timeline_changed.connect(_handle_timeline_changed)
		# Apply the current state immediately so the scene starts correctly
		_handle_timeline_changed(TimelineManager.current_timeline)
	else:
		push_warning("[TimelineObject] TimelineManager autoload not found!")

## ─── Signal Handler ─────────────────────────────────────────────────────────────
func _handle_timeline_changed(new_timeline: int) -> void:
	match new_timeline:
		TimelineManager.Timeline.PAST:
			_apply_visibility(true)
			_on_switch_to_past()
		TimelineManager.Timeline.FUTURE:
			_apply_visibility(false)
			_on_switch_to_future()

## ─── Visibility Logic ───────────────────────────────────────────────────────────
func _apply_visibility(is_past: bool) -> void:
	match visible_in_timeline:
		"PAST":
			visible = is_past
			_set_alternate_visible(not is_past)
		"FUTURE":
			visible = not is_past
			_set_alternate_visible(is_past)
		"BOTH":
			visible = true
			if _alternate_node:
				_alternate_node.visible = false  # primary always wins

func _set_alternate_visible(state: bool) -> void:
	if _alternate_node:
		_alternate_node.visible = state

## ─── Virtual Methods (override in child classes) ────────────────────────────────

## Called when timeline switches to PAST.
func _on_switch_to_past() -> void:
	pass

## Called when timeline switches to FUTURE.
func _on_switch_to_future() -> void:
	pass
