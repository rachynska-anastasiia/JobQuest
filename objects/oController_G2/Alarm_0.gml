if (paper_spawned < papers_to_spawn)
{
	randomize();
	
	var printer_num = irandom_range(1,4);
	
	instance_create_layer((printer_num-1)*31+25, 10, "Instances", oPaper_G2);
	
	paper_spawned += 1;
	
	alarm[0]=paper_interval;
}