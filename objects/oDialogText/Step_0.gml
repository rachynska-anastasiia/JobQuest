text_timer += text_speed;

if (text_timer >= 1)
{
	visible_characters += 1;
	text_timer = 0;
	
	if (visible_characters > string_length(full_text))
	{
		visible_characters = string_length(full_text);
	}
}