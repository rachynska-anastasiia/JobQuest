if (missed>3)
{
	game_over = true;
	
	//деактивуємо об'єкти
	instance_deactivate_all(true);
	
	show_message("You are fired(");
	
	//room_goto() перехід до іншої кімнати
}

if ()