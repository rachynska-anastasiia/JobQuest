draw_set_color(c_white);
draw_set_font(FontBigger);
var display_text = string_copy(text_to_show, 1, visible_characters);
draw_text_ext(100, 680, display_text, 25, 900); //х, у, текст, міжрядковий інтервал, ширина рядка виводу