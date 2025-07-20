//друк рядків по символах
if (visible_characters < string_length(text_to_show))
{
	text_timer+=1;
	if (text_timer >= text_speed)
	{
		text_timer = 0;
		visible_characters += 1;
	}
}

//перехід до наступного рядка
if(keyboard_check_pressed(vk_space))
{
	if (text_stage < array_length(texts)-1)
	{
		text_stage += 1;
		text_to_show = texts[text_stage];
		visible_characters = 0;
		text_timer = 0;
	}
	
	if (text_stage >= array_length(texts)-1)
	{
		room_goto(rFirstGame);
	}
}

//перехід до попереднього рядка
if (keyboard_check_pressed(vk_shift))
{
	if (text_stage > 0)
	{
		text_stage -= 1;
		text_to_show = texts[text_stage];
		visible_characters = 0;
		text_timer = 0;
	}
	if (text_stage == 0)
	{
		room_goto(rMain);
	}
}