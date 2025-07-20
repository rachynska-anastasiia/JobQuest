texts = [
	"Well, hello, Stevie...", "I heard you've done wonderfully with your first two tasks. \n\nThat's so good...", 
	"But...","There's still one more. And this one is from ME.",
	"You see, around here, meeting deadlines is VERY important.",
	"So your little mission will be to deliver some documents to our boss - as quickly as possible, and without breaking things in our lovely office.",
	"Otherwise...", "Well, let's just say, HR will hear about someone's lack of reliability. And that someone might find themselves jobless... \n\nfor quite a while.",
	"Poor recommendations can be so inconvenient, don't you think so?", "Good luck!\n\n/Press [space] to do the third task/", " "
	];
text_stage = 0; //номер рядка
text_to_show = texts[0]; //рядок для відображення
visible_characters = 0; //кількість виведених символів
text_speed = 3; //швидкість друку слів
text_timer = 0; //лічильник кадрів, що вимірює, скільки часу пройшло з друку останнього символу