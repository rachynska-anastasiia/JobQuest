for (var i = 0; i < missed_requests; i += 1)
{
	var scale = 4;
	
    var dx = window_get_width() / 2 - 24 * scale + i * 16 * scale;
    var dy = 16;

    draw_sprite_ext(Sprite25, 0, dx, dy, scale, scale, 0, c_white, 1);
}
