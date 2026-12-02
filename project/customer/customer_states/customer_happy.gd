class_name CustomerHappy
extends CustomerState

@export var happy_exit_progress: float = 0.4


func update(_delta: float, progress: float) -> void:
	if progress >= happy_exit_progress:
		transition_requested.emit(State.ANNOYED)
