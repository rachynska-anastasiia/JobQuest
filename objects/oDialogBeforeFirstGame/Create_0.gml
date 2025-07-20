texts = [
	"[ Press [shift] to return to the menu ]\n\nHe-He-He",
	"So your name is Stevie, right?",
	"Well... \n\nWelcome to your first day in our office!",
	"You've already passed the interview, but to become a real employee, you need to complete three control tasks today",
	"He-He-He",
	"Don't worry, they won't be difficult for you... or maybe they will be... \n\nI don't know",
	"He-He-He",
	"Never mind, buddy :) \n\nFor the first task, you need to give the right papers to our coworkers", 
	"Good luck! He-He-He \n\n[ Press [space] to do the fist task ]", " "
	];
text_stage = 0; //номер рядка
text_to_show = texts[0]; //рядок для відображення
visible_characters = 0; //кількість виведених символів
text_speed = 3; //швидкість друку слів
text_timer = 0; //лічильник кадрів, що вимірює, скільки часу пройшло з друку останнього символу