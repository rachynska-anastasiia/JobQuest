//якщо нажали на праву кнопку й не натискаємо ліву
if(keyboard_check(vk_right) && !keyboard_check(vk_left))
{
	x+=move_spd;
}

//якщо нажали на ліву кнопку й не натискаємо праву
if(keyboard_check(vk_left) && !keyboard_check(vk_right))
{
	x-=move_spd;
}