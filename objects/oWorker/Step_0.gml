if (oGameController.game_over or oGameController.game_win)
    exit;



if (alert_alpha > 0)
	alert_alpha -= 0.01;

if (has_request)
{
    request_timer += 1;

    if (request_timer >= request_limit)
    {
        has_request = false;
        request_timer = 0;

        // Повідомити контролеру про пропуск
        with (oGameController)
        {
            if (!game_over) missed_requests += 1;
        }

        alarm[0] = irandom_range(120, 240); // пауза перед новим запитом
    }
}
