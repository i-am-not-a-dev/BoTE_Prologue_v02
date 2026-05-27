@tool
@icon( "res://general/icons/map_node.svg" )
class_name MapNode extends Control

const SCALE_FACTOR : float = 20

#variables
@export_file( "*.tscn" ) var linked_scene : String : set = _on_scene_set
@export_tool_button( "Update" ) var update_node_action = update_node

@export var entrances_top : Array[ float ] = []
@export var entrances_bottom : Array[ float ] = []
@export var entrances_left : Array[ float ] = []
@export var entrances_right : Array[ float ] = []

var indicator_offset : Vector2 = Vector2.ZERO

@onready var label: Label = $Label
@onready var transition_block: Control = %TransitionBlock

func _ready() -> void:
	if Engine.is_editor_hint():
		pass
	else:
		label.queue_free()
		#create transition blocks
		#check if scene has been discovered by player
	pass

func _on_scene_set( value : String ) -> void:
	if linked_scene != value:
		linked_scene = value
		if Engine.is_editor_hint():
			update_node()
	pass

func update_node() -> void:
	var new_size : Vector2 = Vector2( 960, 540 )
	var transitions : Array[ LevelTransition ] = []
	
	if ResourceLoader.exists( linked_scene ):
		var packed_scene : PackedScene = ResourceLoader.load( linked_scene ) as PackedScene
		if packed_scene:
			var instance = packed_scene.instantiate()
			if instance:
				update_node_label( instance )
				for c in instance.get_children():
					if c is LevelBounds:
						new_size = Vector2( c.width, c.height )
						indicator_offset = c.position
					elif c is LevelTransition:
						transitions.append( c )
				instance.queue_free()
	
	size = new_size / SCALE_FACTOR
	size = size.round()
	create_entrance_data( transitions )
	create_transition_blocks()
	pass

func update_node_label( scene : Node ) -> void:
	if not label:
		label = $Label
	var t : String = scene.scene_file_path
	t = t.replace( "res://levels/", "" )
	t = t.replace( ".tscn", "" )
	label.text = t
	pass

func create_entrance_data(  transitions : Array[ LevelTransition ] ) -> void:
	
	pass

func create_transition_blocks() -> void:
	
	pass
