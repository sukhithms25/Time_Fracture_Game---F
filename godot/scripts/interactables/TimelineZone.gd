## TimelineZone.gd
## Area3D trigger — when the player enters, prompt them to press Q.
extends Area3D

var _triggered := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	if _triggered:
		return
	if body.name == "Player":
		_triggered = true
		if ObjectiveManager:
			ObjectiveManager.set_objective("Press Q to switch timelines")
