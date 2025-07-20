if (!game_over and missed_requests >= 3)
{
    game_over = true;

    with (oFiredText) visible = true;
	
	audio_play_sound(snLoose, 2, false);

    // Затримка перед перезапуском
    alarm[0] = room_speed * 3; // 3 секунди
}

if (!game_win and delivered_documents >= 10)
{
    game_win = true;

    with (oWinText) visible = true;
	
	audio_play_sound(snWin, 10, false);

    // Затримка перед переходом в іншу кімнату
    alarm[1] = room_speed * 3;
}
