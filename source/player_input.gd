extends Node
class_name PlayerInput

var is_entering : bool = false
var _is_entering_buffer : bool = false

func _ready():
	NetworkTime.after_tick.connect(func(_dt, _t): _gather_always())

func _process(_dt: float) -> void:
	if not is_multiplayer_authority():
		return
	
	if Input.is_action_just_pressed("ui_accept"):
		_is_entering_buffer = true

func _gather_always():
	if not is_multiplayer_authority():
		return
	
	is_entering = _is_entering_buffer
	_is_entering_buffer = false
