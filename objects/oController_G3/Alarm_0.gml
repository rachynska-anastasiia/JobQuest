if (barrier_spawned < barrier_to_spawn)
{
	var object_to_show = choose(oBin_G3, oPrinter_G3, oWorker_G3);
	
	//треба ще підібрати позиції для різних об'єктів
	var x_spawn_pos = 150;
	var y_spawn_pos = 90;
	
	if(object_to_show == oBin_G3)
	{
		y_spawn_pos = 88;
	}
	
	if(object_to_show == oWorker_G3)
	{
		y_spawn_pos = 80;
	}
	
	var new_barrieir = instance_create_layer(x_spawn_pos, y_spawn_pos, "Instances", object_to_show);
	
	barrier_spawned += 1;
	
	alarm[0]=barrier_interval;
}