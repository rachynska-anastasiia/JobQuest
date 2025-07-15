var right_key = keyboard_check(vk_right);
var left_key = keyboard_check(vk_left);
var up_key = keyboard_check(vk_up);
var down_key = keyboard_check(vk_down);
var interact_key_pressed = keyboard_check_pressed(vk_space);


// --- Вектор руху ---
x_spd = (right_key - left_key) * move_spd;
y_spd = (down_key - up_key) * move_spd;


// --- Переміщення ---
if x_spd != 0 and y_spd != 0
{
	x += x_spd / sqrt(2);
	y += y_spd / sqrt(2);
}
else
{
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

// --- Взаємодія із працівником ---
if (keyboard_check_pressed(vk_space) and hold_document != -1)
{
	// пошук найближчого працівника
	var _nearest = noone;
	var _nearest_dist = interact_radius;
	
	with(oWorker)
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
		if (hold_document == _nearest.requested_doc)
			hold_document = -1;
		else
		_nearest.alert_alpha = 1;
	}
}


// --- IDLE анімація ---
if x_spd == 0 and y_spd == 0 {image_index = 0;}


// --- Глибина ---
depth = -bbox_bottom;