draw_self();

if (alert_alpha > 0)
{
	draw_set_alpha(alert_alpha);
	draw_sprite(sAlert, 0, x, y - 16);
	draw_set_alpha(1);
}