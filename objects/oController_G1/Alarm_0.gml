if (paper_spawned < papers_to_spawn)
{
	randomize();
	
	var printer_num = irandom_range(1,4);
	
	instance_create_layer(printer_num*32, 10, "Instances", oPaper_G1);
	
	audio_play_sound(snPrinter, 2, false);
	
	paper_spawned += 1;
	
	alarm[0]=paper_interval;
}