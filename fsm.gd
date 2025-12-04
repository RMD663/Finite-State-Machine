extends Node
class_name FiniteStateMachine

var states : Dictionary
var current_state : State

## If this is not set up, it will use the first child in the FSM tree
@export var initial_state : State

func _ready() -> void:
	setup_states()
	if initial_state:
		next_state(initial_state.name.to_lower())
	else:
		initial_state = get_child(0)

func _process(delta: float) -> void:
	if current_state:
		current_state.process(delta)

func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_process(delta)

# Removes current state; if the new state is valid, swaps it with the current
func next_state(state : String) -> void:
	var new_state = get_state(state.to_lower())
	if new_state:
		if current_state:
			current_state.on_exit()
		current_state = new_state
		current_state.on_ready()
	else:
		printerr("Invalid state: " + state)

# Add all states to the list
func setup_states() -> void:
	for child in get_children():
		if child is State:
			states.get_or_add(child.name.to_lower(), child)

# If the state exists, returns it; else, returns null
func get_state(state_name : String):
	return self.states.get(state_name.to_lower()) if self.states.has(state_name.to_lower()) else null
