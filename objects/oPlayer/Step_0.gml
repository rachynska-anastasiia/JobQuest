if (oGameController.game_over or oGameController.game_win)
    exit;
	

var right_key = keyboard_check(vk_right);
var left_key = keyboard_check(vk_left);
var up_key = keyboard_check(vk_up);
var down_key = keyboard_check(vk_down);


// --- Вектор руху ---
x_spd = (right_key - left_key) * move_spd;
y_spd = (down_key - up_key) * move_spd;


// --- Встановлення спрайту ---
mask_index = sprite[DOWN]
if y_spd = 0
{
	if x_spd > 0 {face = RIGHT}
	else if x_spd < 0 {face = LEFT}
}
else if x_spd = 0
{
	if y_spd > 0 {face = DOWN} 
	else if y_spd < 0 {face = UP}
}
sprite_index = sprite[face];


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


// --- Взаємодія із принтером, працівником та смітником ---
if (keyboard_check_pressed(vk_space))
{
	if (hold_document == -1)
	{
		// пошук найближчого принтера
		var nearest_printer = noone;
		var nearest_dist = interact_radius;
	
		with(oPrinter)
		{
			var dist = point_distance(x, y, other.x, other.y)
			if (dist <= other.interact_radius and dist < nearest_dist)
			{
				nearest_printer = id;
				nearest_dist = dist;
			}
		}
	
		if (nearest_printer != noone)
		{
			audio_play_sound(snPrinter, 1, false);
			hold_document = nearest_printer.image_index;
		}
	}
	else
	{
		// пошук найближчого працівника
		var nearest_worker = noone;
		var nearest_dist = interact_radius;
		
		with(oWorker)
		{
			var dist = point_distance(x, y, other.x, other.y)
			if (dist <= other.interact_radius and dist < nearest_dist)
			{
				nearest_worker = id;
				nearest_dist = dist;
			}
		}
	
		if (nearest_worker != noone)
		{
			if (hold_document == nearest_worker.requested_doc)
			{
				audio_play_sound(snPaper, 1, false);
				hold_document = -1;

				with (nearest_worker)
				{
					has_request = false;
					alarm[0] = irandom_range(120, 300); // 2–5 секунд до нового замовлення
				}
				
				with (oGameController)
			    {
			        if (!game_win) delivered_documents += 1;
			    }
			}
			else
			{
				audio_play_sound(snWarning, 1, false);
				nearest_worker.alert_alpha = 1;
			}
		}
	}
	
	// Викинути документ
	if (hold_document != -1)
	{
		var nearest_bin = noone;
		var nearest_dist = interact_radius;
		
		with (oTrashBin)
		{
			var dist = point_distance(x, y, other.x, other.y);
			if (dist <= other.interact_radius and dist < nearest_dist)
			{
				nearest_bin = id;
				nearest_dist = dist;
			}
		}
	
		if (nearest_bin != noone)
		{
			audio_play_sound(snPaper, 1, false);
			hold_document = -1;
		}
	}
}


// --- IDLE анімація ---
if x_spd == 0 and y_spd == 0 {image_index = 0;}


// --- Глибина ---
depth = -bbox_bottom;