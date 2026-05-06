extends Node
class_name Player

## Player script

@export var rollback_syncronizer : RollbackSynchronizer = null
@export var rewindable_state_machine : RewindableStateMachine = null
@export var player_input : PlayerInput = null

## Players current vehicle path if any.
var current_vehicle_path : NodePath = ""

func _ready() -> void:
	var id_from_name : int = int(name.trim_prefix("Player"))
	player_input.set_multiplayer_authority(id_from_name)
	rollback_syncronizer.process_settings()
	rewindable_state_machine.transition(&"Idle")

func _rollback_tick(_delta : float, tick : int, is_fresh : bool):
	print_rollback_fresh(rewindable_state_machine.state, tick, is_fresh)
	print_rollback_fresh("vehicle_path: " + str(current_vehicle_path), tick, is_fresh)

func print_rollback_fresh(msg : String, tick : int, is_fresh : bool) -> void:
	var fresh_str := "fresh" if is_fresh else "rollback"
	var tick_str :=  "#" + str(tick)
	var server_str := "server" if multiplayer.is_server() else "client"
	
	print(server_str + " " + tick_str + " " + fresh_str + " : " + msg)


func print_rollback(msg : String, tick : int) -> void:
	var tick_str :=  "#" + str(tick)
	var server_str := "server" if multiplayer.is_server() else "client"
	
	print(server_str + " " + tick_str + " : " + msg)
