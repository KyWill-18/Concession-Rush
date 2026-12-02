class_name CustomerServed
extends CustomerState

signal exited


func update(_delta: float, progress: float) -> void:
	if progress <= 0.0:
		exited.emit()
