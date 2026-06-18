extends Node
class_name StateMachine

signal state_changed(state_name: String)

@export var initial_state: State

var current_state: State
var states: Dictionary = {}

func _ready() -> void:
	for child: Node in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.state_machine = self
			child.host = get_parent()
	if initial_state:
		current_state = initial_state
		current_state.enter()

func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)

func _process(delta: float) -> void:
	if current_state:
		current_state.process_update(delta)

func transition_to(state_name: String) -> void:
	var new_state_name: String = state_name.to_lower()
	if not states.has(new_state_name):
		return
	var new_state: State = states[new_state_name]
	if new_state == current_state:
		return
	if current_state:
		current_state.exit()
	current_state = new_state
	current_state.enter()
	state_changed.emit(new_state_name)
