@tool
extends RewindableState
class_name _InVehicle

## InVehicle state for the player.

@export var player : Player = null

## [i]override[/i] to implement game logic
func tick(_delta: float, _tick: int, _is_fresh: bool) -> void:
	if player and player.player_input.is_entering:
		player.current_vehicle_path = ""
		state_machine.transition("Idle")

## [i]override[/i] to implement game logic reacting to state transitions
func enter(_previous_state: RewindableState, _tick: int) -> void:
	print_rollback("Enter called on in_vehicle state", _tick)


## [i]override[/i] to implement game logic reacting to state transitions
func exit(_next_state: RewindableState, _tick: int) -> void:
	print_rollback("Exit called on in_vehicle state", _tick)


## [i]override[/i] to implement custom transition validation logic
func can_enter(_previous_state: RewindableState) -> bool:
	return true


## [i]override[/i] to implement visuals / effects reacting to state transitions
func display_enter(_previous_state: RewindableState, _tick: int) -> void:
	print_rollback("Display enter called on in_vehicle state", _tick)


## [i]override[/i] to implement visuals / effects reacting to state transitions
func display_exit(_next_state: RewindableState, _tick: int) -> void:
	print_rollback("Display exit called on in_vehicle state", _tick)

func print_rollback(msg : String, _tick : int) -> void:
	var tick_str :=  "#" + str(_tick)
	var server_str := "server" if multiplayer.is_server() else "client"
	
	print(server_str + " " + tick_str + " : " + msg)
