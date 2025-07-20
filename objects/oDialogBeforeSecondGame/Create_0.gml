texts = [
	"Well, well, well...", "You passed the first task. \n\nBravo...", 
	"Now let's see how you're gonna pass my challenge. \n\nIt won't be as laughably easy as the first one.",
	"You need to prove that you can handle stress... Real stress... Like papers flying out of random printers while you're trying to catch them before they vanish into the bureaucratic void, which we call an office... ",
	"Good luck, boy... You'll need it. \n\n[ Press [space] to do the second task ]" , " "
	];
text_stage = 0; //номер рядка
text_to_show = texts[0]; //рядок для відображення
visible_characters = 0; //кількість виведених символів
text_speed = 3; //швидкість друку слів
text_timer = 0; //лічильник кадрів, що вимірює, скільки часу пройшло з друку останнього символу