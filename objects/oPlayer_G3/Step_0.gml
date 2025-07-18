var right_key = keyboard_check(vk_right);
var left_key = keyboard_check(vk_left);
var up_key = keyboard_check(vk_up);
var down_key = keyboard_check(vk_down);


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