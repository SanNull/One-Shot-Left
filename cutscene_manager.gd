class_name CutsceneManager
extends AnimationPlayer

signal cutscene_ended
@onready var dialogue_control := $Dialogue
var animation_ended: bool = false

enum STOP_AT {
	NO_STOP = -1,
	TIL_END = 0
}

func _ready() -> void:
	dialogue_control.dialogue_returned.connect(_check_emit_cutscene_finished)
	start_cutscene(("Cutscene/Introduction"))

func _check_emit_cutscene_finished(dialogue_ended: bool):
	if  animation_ended == true:
		cutscene_ended.emit()
		return
	elif animation_ended == false and is_playing() == false:
		play()

func start_cutscene(animation: String):
	animation_ended = false
	play(animation)
	await cutscene_ended
	print("terminei")

#Used functions at cutscene
func start_dialogue(dialogue: DialogueText, stop_at : STOP_AT = STOP_AT.NO_STOP):
	_check_pause(stop_at)
	dialogue_control.start_dialogue(dialogue, stop_at)

func resume_dialogue(stop_at : STOP_AT = STOP_AT.NO_STOP):
	_check_pause(stop_at)
	dialogue_control.resume_dialogue(stop_at)

func _check_pause(stop_at: STOP_AT):
	if stop_at != STOP_AT.NO_STOP:
		pause()


func _on_animation_finished(anim_name: StringName) -> void:
	animation_ended = true
	if dialogue_control.visible:
		return #It will trigger it on its own
	cutscene_ended.emit()
