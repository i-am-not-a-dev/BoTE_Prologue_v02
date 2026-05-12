extends Player

@onready var visuals = $Visuals

func update_direction() -> void:
	var prev_direction : Vector2 = direction
	
	var x_axis = Input.get_axis("left", "right")
	var y_axis = Input.get_axis("jump", "crouch")
	direction = Vector2(x_axis, y_axis)
	
	if prev_direction.x != direction.x:
		if direction.x < 0:
			visuals.scale.x = -1
		elif direction.x > 0:
			visuals.scale.x = 1
