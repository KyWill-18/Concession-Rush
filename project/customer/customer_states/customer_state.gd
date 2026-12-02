class_name CustomerState
extends Node

#Emitted by state subclasses, not the base script
@warning_ignore("unused_signal")

signal transition_requested(next_state: State)

enum State { HAPPY, ANNOYED, ANGRY, SERVED }

@export var emote: Texture2D


func enter() -> void:
	pass


func update(_delta: float, _progress: float) -> void:
	pass


func exit() -> void:
	pass
