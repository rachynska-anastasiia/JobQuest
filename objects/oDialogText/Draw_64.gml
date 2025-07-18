draw_set_color(c_black);
//draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_font(FontBigger);
var display_text = string_copy(text_to_show, 1, visible_characters);
draw_text_ext(100, 130, display_text, 20, 700); //х, у, текст, міжрядковий інтервал, ширина рядка виводу