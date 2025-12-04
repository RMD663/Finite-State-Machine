extends Node
class_name State

var fsm : FiniteStateMachine

func _ready() -> void:
	fsm = get_parent()

func on_ready() -> void:
	pass

func process(_delta : float) -> void:
	pass

func physics_process(_delta : float) -> void:
	pass

func on_exit() -> void:
	pass

func change_state(new_state) -> void:
	fsm.next_state(new_state)
