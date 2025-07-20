y+=0.65;

if (y>room_height-sprite_height/2)
{
	//пропустили об'єкт
	if (instance_exists(global.controller))
	{
		global.controller.missed += 1;
	}
	
	audio_play_sound(snWarning, 2, false);
	//знищили об'єкт
	instance_destroy();
}