class_name Player extends CharacterBody2D

const DEBUG_JUMP_INDICATOR = preload("uid://serhxgbygh2s")


#region /// on ready variables
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var collision_shape_stand: CollisionShape2D = $CollisionShapeStand
@onready var collision_shape_crouch: CollisionShape2D = $CollisionShapeCrouch
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var one_way_platform_shape_cast: ShapeCast2D = $OneWayPlatformShapeCast

#endregion

#region /// export variables
@export var move_speed : float = 150
@export var max_fall_velocity :float = 600
#endregion


#region /// state machine variables
var states : Array[ PlayerState ]
var current_state : PlayerState : 
	get : return states.front()
var previous_state : PlayerState :
	get : return states[ 1 ]
#endregion

#region /// standard variables
var direction : Vector2 = Vector2.ZERO
var gravity : float = 980
var gravity_multiplier : float = 1.0
#endregion

#region /// player stats
var hp : float = 20 :
	set( value ) :
		hp = clampf( value, 0, max_hp )
		Messages.player_health_changed.emit( hp, max_hp )
		
var max_hp : float = 20 :
	set( value ) :
		max_hp = value
		Messages.player_health_changed.emit( hp, max_hp )
		
var dash : bool = false
var double_jump : bool = false
var ground_slam : bool = false

#endregion

func _ready() -> void:
	if get_tree().get_first_node_in_group("Player") != self :
		self.queue_free()
	initialise_states()
	self.call_deferred( "reparent", get_tree(). root )
	Messages.player_healed.connect( _on_player_healed )
	pass


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed( "action" ):
		Messages.player_interacted.emit( self )
	elif event.is_action_pressed( "pause" ):
		get_tree().paused = true
		var pause_menu : PauseMenu = load( "res://pause_menu/pause_menu.tscn" ).instantiate()
		add_child( pause_menu )
		return
	
	
	#get rid of later
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_MINUS:
			hp -= 2
		elif event.keycode == KEY_EQUAL:
			hp += 2
		#get rid of later
		
	change_state( current_state.handle_input( event ) )
	pass

func _process(_delta: float) -> void:
	update_direction()
	change_state( current_state.process( _delta ) )
	pass


func _physics_process(_delta: float) -> void:
	velocity.y += gravity * _delta * gravity_multiplier
	velocity.y = clampf( velocity.y, -1000.0, max_fall_velocity )
	change_state( current_state.physics_process( _delta ) )
	move_and_slide()
	pass



func initialise_states() -> void: 
	states = []
	for c in $States.get_children():
		if c is PlayerState:
			states.append( c )
			c.player = self
		pass
	
	if states.size() == 0:
		return
	
	
	for state in states:
		state.init()
	
	change_state( current_state )
	current_state.enter()
	$Label.text = current_state.name
	pass


func change_state( new_state : PlayerState ) -> void:
	if new_state == null:
		return
	elif new_state == current_state:
		return
	
	if current_state:
		current_state.exit()
	
	states.push_front( new_state )
	current_state.enter()
	states.resize( 3 )
	$Label.text = current_state.name
	pass


func update_direction() -> void:
	var prev_direction : Vector2 = direction
	
	var x_axis = Input.get_axis("left", "right")
	var y_axis = Input.get_axis("jump", "crouch")
	direction = Vector2(x_axis, y_axis)
	
	if prev_direction.x != direction.x:
		if direction.x < 0:
			sprite_2d.flip_h = true
		elif direction.x > 0:
			sprite_2d.flip_h = false
	
	pass



func _on_player_healed( amount : float ) -> void:
	hp += amount
	pass
