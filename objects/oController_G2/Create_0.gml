missed = 0;

oPaper_G2.visible = true;
oFiredText.visible = false;
game_over=false;

global.controller = id;

total_game_time = room_speed * 15;

paper_interval = room_speed * 2;

papers_to_spawn = floor(total_game_time/paper_interval);

paper_spawned = 0;

alarm[0] = paper_interval;