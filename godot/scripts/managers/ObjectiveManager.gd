## ObjectiveManager.gd
## Autoload singleton that tracks the current objective.
## Any UI node can connect to objective_changed to display it.
extends Node

signal objective_changed(text: String)

var current_objective: String = ""

func set_objective(text: String) -> void:
	current_objective = text
	objective_changed.emit(text)
	print("[ObjectiveManager] ", text)
