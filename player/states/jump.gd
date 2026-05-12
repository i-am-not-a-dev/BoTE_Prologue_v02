class_name PlayerStateJump extends PlayerState


@export var jump_velocity : float = 450.0



# what happens when this state is initialised?
func init() -> void:
	pass


# what happens when we enter this state?
func enter() -> void:
	player.animation_player.play( "jump" )
	player.animation_player.pause()
	#player.add_debug_indicator( Color.LIME_GREEN )
	player.velocity.y = -jump_velocity
	pass


# what happens when we exit this state?
func exit() -> void:
	#player.add_debug_indicator( Color.YELLOW )
	pass


# what happens when an input is pressed?
func handle_input( _event : InputEvent ) -> PlayerState:
	if _event.is_action_released( "jump" ):
		player.velocity.y *= 0.5
		return jump
	return next_state


# what happens each process tick in this stae?
func process( _delta: float ) -> PlayerState:
	set_jump_frame()
	return next_state


# what happens each physics_process tick in this stae?
func physics_process( _delta: float ) -> PlayerState:
	if player.velocity.y < 0:
		return next_state
	if player.velocity.y >= 0:
		return fall
	player.velocity.x = player.direction.x * player.move_speed
	if player.is_on_floor():
		return idle
	return next_state



func set_jump_frame() -> void:
	var frame : float = remap( player.velocity.y, -jump_velocity, 0.0, 0.0, 0.5 )
	player.animation_player.seek( frame, true )
	pass
