class_name PauseMenu extends CanvasLayer

#region /// On ready variables
@onready var pause_screen: Control = %PauseScreen
@onready var system: Control = %System

@onready var system_menu_butt: Button = %SystemMenuButt

@onready var back_to_map_butt: Button = %BackToMapButt
@onready var back_to_title_butt: Button = %BackToTitleButt


@onready var music_slider: HSlider = %MusicSlider
@onready var sfx_slider: HSlider = %SFXSlider
@onready var ui_slider: HSlider = %UISlider
#endregion

var player : Player


func _ready() -> void:
	#grab player
	show_pause_screen()
	system_menu_butt.pressed.connect( show_system_menu )
	# audio setup
	setup_system_menu()
	pass


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed( "ui_cancel" ):
		#get_viewport().set_input_as_handled()
		get_tree().paused = false
		queue_free()
	if pause_screen.visible == true:
		if event.is_action_pressed( "ui_right" ) or event.is_action_pressed( "ui_down" ) :
			system_menu_butt.grab_focus()
	pass


func show_pause_screen() -> void:
	pause_screen.visible = true
	system.visible = false
	
	pass

func show_system_menu() -> void:
	pause_screen.visible = false
	system.visible = true
	back_to_map_butt.grab_focus()
	pass

func setup_system_menu() -> void:
	#set up sliders
	back_to_title_butt.pressed.connect( _on_back_to_title_pressed )
	back_to_map_butt.pressed.connect( show_pause_screen )
	pass


func _on_back_to_title_pressed() -> void:
	#free player
	SceneManager.transition_scene( "res://title_screen/TitleScreen.tscn", "", Vector2.ZERO, "up" )
	get_tree().paused = false
	queue_free()
	pass
