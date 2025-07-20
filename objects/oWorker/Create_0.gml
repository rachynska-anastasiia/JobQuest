depth = -bbox_bottom;

randomize();

has_request = true;
requested_doc = irandom(3);
alert_alpha = 0;

request_limit = irandom_range(300, 600);
missed = false;

request_timer = 0;
request_delay = 0;