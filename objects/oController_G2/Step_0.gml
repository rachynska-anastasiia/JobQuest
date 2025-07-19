if (missed==3)
{
	var sleep_seconds = 3;
	//приховуємо листочок, що падає
	oPaper_G2.visible = false;
	//відтягуємо спавн нового листочка
	alarm[0]=room_speed*(sleep_seconds+1);
	//показуємо текст програшу
	oFiredText.visible = true;
	//запускаємо таймер до перезапуску гри
	alarm[2]=room_speed*sleep_seconds;
	
}

//коли всі листочки заспавнилися та впали
if(!game_over && paper_spawned == papers_to_spawn && instance_number(oPaper_G2) == 0)
{
	oWinText.visible = true;
	game_over=true;
	alarm[1]=room_speed*3;
}