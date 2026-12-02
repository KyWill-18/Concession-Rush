class_name CustomerAnnoyed
extends CustomerState

@export var annoyed_exit_progress: float = 0.8


func update(_delta: float, progress: float) -> void:
	if progress >= annoyed_exit_progress:
		transition_requested.emit(State.ANGRY)
