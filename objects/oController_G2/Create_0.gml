missed = 0;
game_over = false;
global.controller = id;

total_game_time = room_speed * 26;

paper_interval = room_speed * 3;

papers_to_spawn = floor(total_game_time/paper_interval);

paper_spawned = 0;
alarm[0] = paper_interval;