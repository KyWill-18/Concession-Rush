class_name CustomerAngry
extends CustomerState

signal reached_end

@export var angry_exit_progress: float = 1.0


func update(_delta: float, progress: float) -> void:
	if progress >= angry_exit_progress:
		reached_end.emit()
