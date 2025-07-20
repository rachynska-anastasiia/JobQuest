for (var i = 0; i < missed_requests; i += 1)
{
	var dx = 16 + i * 20; // відступ між іконками
	var dy = 16;

	draw_sprite(Sprite25, 0, dx, dy);
}
