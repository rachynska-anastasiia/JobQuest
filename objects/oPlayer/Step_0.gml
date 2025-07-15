// --- Пеерміщення ---
var h_input = keyboard_check(vk_right) - keyboard_check(vk_left);
var v_input = keyboard_check(vk_down) - keyboard_check(vk_up);

if (h_input != 0 || v_input != 0)
{
    // обчислення напрямку
    face_dir = point_direction(0, 0, h_input, v_input);

    // нормалізований рух
    var x_spd = lengthdir_x(move_spd, face_dir);
    var y_spd = lengthdir_y(move_spd, face_dir);

    x += x_spd;
    y += y_spd;
}

// --- Взаємодія із принтером ---
if (keyboard_check_pressed(vk_space) and hold_document == -1)
{
	// пошук найближчого принтера
	var _nearest = noone;
	var _nearest_dist = interact_radius;
	
	with(oPrinter)
	{
		var _dist = point_distance(x, y, other.x, other.y)
		if (_dist <= other.interact_radius)
		{
			if ( _dist < _nearest_dist)
			{
				_nearest = id;
				_nearest_dist = _dist;
			}
		}
	}
	
	if (_nearest != noone)
	{
		//hold_document = _nearest.color;
		
		// --- ДЕБАГ ---
		show_debug_message("Взаємодія з принтером: ID = " + string(_nearest.id));
		
		//програти анімацію друкування
	}
}