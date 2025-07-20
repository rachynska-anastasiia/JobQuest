missed = 0;

oPaper_G1.visible = true;
oFiredText.visible = false;
game_over=false;

global.controller = id;

total_game_time = room_speed * 45;

paper_interval = room_speed * 1.75;

papers_to_spawn = floor(total_game_time/paper_interval);

paper_spawned = 0;

alarm[0] = paper_interval;