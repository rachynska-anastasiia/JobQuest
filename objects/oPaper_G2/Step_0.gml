y+=1;

if (y>room_height-sprite_height/2)
{
	//пропустили об'єкт
	oController_G2.missed+=1;
	
	//знищили об'єкт
	instance_destroy();
}