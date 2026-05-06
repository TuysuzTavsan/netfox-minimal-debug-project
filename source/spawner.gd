extends Node
class_name Spawner

## Spawns player scene when player connects.
## Existing players are synced via multiplayerspawner.

## Player scene.
@export var player_scene : PackedScene = null

## Players as dictionary. Key is their peer id.
var players : Dictionary[int, Node] = {}

func _ready():
	NetworkEvents.on_peer_join.connect(_on_peer_joined)
	NetworkEvents.on_peer_leave.connect(_on_peer_left)

func _on_peer_joined(id : int) -> void:
	# Somehow this event is fired for id 1, ignore it.
	if id == 1:
		return
	
	_add_new_client(id)

func _on_peer_left(id : int) -> void:
	_erase_left_client(id)

# Adds new client node on the server.
func _add_new_client(id : int) -> void:
	if not multiplayer.is_server():
		return
	
	var new_player := player_scene.instantiate() as Node
	new_player.name = "Player" + str(id)
	players[id] = new_player
	
	add_child(new_player)

# Erases client node on the server.
func _erase_left_client(id : int) -> void:
	if not multiplayer.is_server():
		return
	
	var left_player := players[id]
	
	if left_player:
		left_player.queue_free()
	
	players.erase(id)
