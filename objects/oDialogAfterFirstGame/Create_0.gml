texts = [
	"He-He-He", "You passed the first task \n\nWell done!", 
	"Now let's see how you're gonna pass the next challenge\n\nIt won't be as laughably easy as the first one",
	"But don't worry, buddy \n\nHe-He-He",
	"You need to prove that you can handle real stress. So just give the right papers to our coworkers from printers as quickly as possible",
	"Good luck, boy! You'll need it :) \n\n[ Press [space] to do the second task ]" , " "
	];
text_stage = 0; //номер рядка
text_to_show = texts[0]; //рядок для відображення
visible_characters = 0; //кількість виведених символів
text_speed = 2; //швидкість друку слів
text_timer = 0; //лічильник кадрів, що вимірює, скільки часу пройшло з друку останнього символу