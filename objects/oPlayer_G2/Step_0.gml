//якщо нажали на праву кнопку й не натискаємо ліву
if(keyboard_check(vk_right) && !keyboard_check(vk_left))
{
	x+=move_spd;
	oPlayer_G2.sprite_index = sPlayerRight;
}
//якщо нажали на ліву кнопку й не натискаємо праву
else if(keyboard_check(vk_left) && !keyboard_check(vk_right))
{
	x-=move_spd;
	oPlayer_G2.sprite_index = sPlayerLeft;
}
//якщо стоїть
else
{
	oPlayer_G2.sprite_index = sPlayerStatic;
}

//щоб не виходив за межі кімнати
var hw = sprite_width*0.5;
x=clamp(x, hw, room_width-hw)