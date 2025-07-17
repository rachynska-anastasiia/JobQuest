draw_self();

var offset_y = 19;
if (has_request)
	draw_sprite(sDocument, requested_doc, x, y - offset_y);

if (alert_alpha > 0)
{
	draw_set_alpha(alert_alpha);
	draw_sprite(sAlert, 0, x, y - offset_y);
	draw_set_alpha(1);
}