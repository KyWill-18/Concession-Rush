extends CanvasLayer

@onready var _score_label: Label = $Control/ScoreLabel
@onready var _hearts_label : Label = $Control/HeartsLabel
@onready var _message_label: Label = $Control/MessageLabel
@onready var _play_again_button: Button = $Control/PlayAgainButton
@onready var _message_background: ColorRect = $Control/MessageBackground

func _ready() -> void:
	_play_again_button.pressed.connect(_on_play_again_button_pressed)


func set_score(score: int) -> void:
	_score_label.text = "Score: %d" % score


func set_hearts(hearts: int) -> void:
	_hearts_label.text = "Hearts Remaining: %d" % hearts


func show_message(text: String) -> void:
	_message_label.text = text
	_message_label.show()
	_play_again_button.show()
	_message_background.show()


func _on_play_again_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
