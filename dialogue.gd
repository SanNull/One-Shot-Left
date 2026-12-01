extends Control

signal dialogue_returned(finished: bool)
@onready var label = $Box/RichLabel

var current_dialogue: DialogueText

var idx := 0
var max_idx = -1

func _advance_dialogue():
	if idx >= current_dialogue.get_size() or (idx >= max_idx and max_idx != -1):
		_stop_dialogue(idx >= current_dialogue.get_size())
		return
	label.text = current_dialogue.lines[idx]
	idx += 1

func start_dialogue(dialogue: DialogueText, stop_at := -1):
	idx = 0
	max_idx = dialogue.get_size() if stop_at == 0 else stop_at
	show()
	current_dialogue = dialogue
	_advance_dialogue()

func resume_dialogue(stop_at := -1):
	max_idx = current_dialogue.get_size() if stop_at == 0 else stop_at
	_advance_dialogue()
	show()

func _stop_dialogue(dialogue_finished: bool):
		hide()
		idx = 0 if dialogue_finished else idx
		max_idx = -1
		label.text = ""
		dialogue_returned.emit(dialogue_finished)

func _ready() -> void:
	hide()

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("click") and visible:
		_advance_dialogue()
