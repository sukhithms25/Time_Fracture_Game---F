## ExitTrigger.gd
## Area3D trigger — when the player enters, transition to the next level.
## Only active in FUTURE timeline (door is open).
extends Area3D

@export var next_scene: String = "res://scenes/levels/Room1_TemporalBridge.tscn"

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		# Only allow exit in FUTURE timeline
		if TimelineManager and TimelineManager.is_future():
			print("[ExitTrigger] Player reached exit — loading next level")
			get_tree().change_scene_to_file(next_scene)
		else:
			# In PAST, door is locked — hint the player
			if ObjectiveManager:
				ObjectiveManager.set_objective("The door is locked... try another time")
