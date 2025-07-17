draw_self();

if(hold_document != -1)
{
	var doc_sprite = sDocument;
	var doc_offset_y = 25;
	
	draw_sprite(sDocument, hold_document, x, y - doc_offset_y);
}

/*
// ДЕБАГ: коло радіусу взаємодії
draw_set_color(c_lime);
draw_set_alpha(0.3);
draw_circle(x, y, interact_radius, false);
draw_set_alpha(1);
