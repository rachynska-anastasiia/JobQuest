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
