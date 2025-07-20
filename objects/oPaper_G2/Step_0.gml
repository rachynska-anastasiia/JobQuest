y+=0.5;

if (y>room_height-sprite_height/2)
{
	//пропустили об'єкт
	if (instance_exists(global.controller)) 
	{
		global.controller.missed += 1;
		
	}
	
	//знищили об'єкт
	instance_destroy();
}