extends Node
## Global signal hub. Systems emit and listen here instead of
## referencing each other directly.

@warning_ignore("unused_signal")
signal game_state_changed(new_state: int)
@warning_ignore("unused_signal")
signal shard_collected(shard_id: StringName)
@warning_ignore("unused_signal")
signal dialogue_requested(dialogue_id: StringName)