//показ знаків-фейлів
if (missed==1)oFailedSign_G1.visible=true;

if (missed==2)
{
	instance_create_layer(144, 18, "Instances", oFailedSign_G1);
	oFailedSign_G1.visible=true;
}
	
if (missed==3)
{
	if(!game_over)audio_play_sound(snLoose, 3, false);
	instance_create_layer(144,36, "Instances", oFailedSign_G1);
	oFailedSign_G1.visible=true;
	
	var sleep_seconds = 1;
	game_over=true;
	
	//приховуємо листочок, що падає
	if(instance_exists(oPaper_G1))oPaper_G1.visible = false;
	
	//відтягуємо спавн нового листочка
	alarm[0]=room_speed*(sleep_seconds+1);
	
	//показуємо текст програшу
	oFiredText.visible = true;
	
	//запускаємо таймер до перезапуску гри
	alarm[2]=room_speed*sleep_seconds;
}

//коли всі листочки заспавнилися та впали
if(!game_over && paper_spawned == papers_to_spawn && instance_number(oPaper_G1) == 0)
{
	oWinText.visible = true;
	audio_play_sound(snWin, 2, false);
	game_over=true;
	alarm[1]=room_speed*2;
}
