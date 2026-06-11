## IntroCorridor.gd
## Level controller for Chunk 1 — Awakening.
## Sets up the corridor, listens for first timeline switch,
## and updates objectives as the player progresses.
extends Node3D

var _first_switch_done := false

func _ready() -> void:
	# Ensure we start in PAST
	if TimelineManager:
		TimelineManager.set_timeline(TimelineManager.Timeline.PAST)
		TimelineManager.timeline_changed.connect(_on_timeline_changed)

func _on_timeline_changed(new_timeline: int) -> void:
	if not _first_switch_done:
		_first_switch_done = true
		if ObjectiveManager:
			ObjectiveManager.set_objective("Find a way through the door")
