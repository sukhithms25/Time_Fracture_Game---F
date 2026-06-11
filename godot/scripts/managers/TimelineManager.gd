## TimelineManager.gd
## Autoload singleton that controls which timeline (PAST / FUTURE) is active.
## Any node can read TimelineManager.current_timeline or connect to timeline_changed.
extends Node

## ─── Enums ──────────────────────────────────────────────────────────────────────
enum Timeline { PAST, FUTURE }

## ─── Signals ────────────────────────────────────────────────────────────────────
## Emitted whenever the timeline changes.  Listeners receive the new Timeline value.
signal timeline_changed(new_timeline: Timeline)

## Emitted right before the switch happens (for screen-flash / glitch FX).
signal timeline_switch_started()

## Emitted after the switch is fully complete.
signal timeline_switch_completed()

## ─── State ──────────────────────────────────────────────────────────────────────
var current_timeline: Timeline = Timeline.PAST
var is_switching: bool = false

## How long the transition effect takes (seconds).  Objects listen for this so
## they can lerp their materials / positions / etc.
@export var switch_duration: float = 0.5

## Whether the player is currently allowed to switch timelines.
var switch_enabled: bool = true

## ─── Lifecycle ──────────────────────────────────────────────────────────────────
func _ready() -> void:
	print("[TimelineManager] Initialized – starting in PAST timeline")

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("timeline_switch") and switch_enabled and not is_switching:
		switch_timeline()

## ─── Public API ─────────────────────────────────────────────────────────────────

## Toggle between PAST ↔ FUTURE.
func switch_timeline() -> void:
	if is_switching:
		return

	is_switching = true
	timeline_switch_started.emit()

	# Determine the target timeline
	var target: Timeline
	if current_timeline == Timeline.PAST:
		target = Timeline.FUTURE
	else:
		target = Timeline.PAST

	# Wait for the transition duration (gives effects time to play)
	var tween := create_tween()
	tween.tween_interval(switch_duration)
	await tween.finished

	# Commit the switch
	current_timeline = target
	timeline_changed.emit(current_timeline)
	print("[TimelineManager] Switched to: ", Timeline.keys()[current_timeline])

	is_switching = false
	timeline_switch_completed.emit()

## Force a specific timeline without transition (used for level setup).
func set_timeline(target: Timeline) -> void:
	current_timeline = target
	timeline_changed.emit(current_timeline)
	print("[TimelineManager] Set to: ", Timeline.keys()[current_timeline])

## Check helpers
func is_past() -> bool:
	return current_timeline == Timeline.PAST

func is_future() -> bool:
	return current_timeline == Timeline.FUTURE

## Enable / disable switching (used during puzzles, cutscenes, etc.)
func enable_switching() -> void:
	switch_enabled = true

func disable_switching() -> void:
	switch_enabled = false
