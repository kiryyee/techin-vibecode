extends Node
## Holds global game state. Other systems react via EventBus.

const GAME_VERSION: String = "0.1.0"

enum GameState { MENU, PLAYING, PAUSED }

var state: GameState = GameState.MENU


func _ready() -> void:
	print("Pavogta žvaigždė v%s started" % GAME_VERSION)


func set_state(new_state: GameState) -> void:
	if new_state == state:
		return
	state = new_state
	EventBus.game_state_changed.emit(state)