extends Node2D
var visibility = true
var turn = "user"
var userChoice = null
var botChoice = null
func algo ():
	print("Print")

# Called when the node enters the scene tree for the first time.
func _ready() :
	$Button.pressed.connect(algo)



 
		 
func _process(delta: float) -> void:
	if(turn == "bot"):
		turn = "user"
		print(userChoice)
		var options = ["stone","paper","scissor"]
		botChoice = options.pick_random()
		
		print(botChoice)
		if(userChoice == "stone" and botChoice == "paper"):
			$Label.text = "Bot won"
			turn = "user"
		elif(userChoice == "stone" and botChoice == "scissor"):
			$Label.text = "User won"
			turn = "user"
		elif(userChoice == "stone" and botChoice == "stone"):
			$Label.text = "Match Tied"
			turn = "user"
			
		elif(userChoice == "paper" and botChoice == "paper"):
			$Label.text = "Match Tied"
			turn = "user"
		elif(userChoice == "paper" and botChoice == "stone"):
			$Label.text = "User Won"
			turn = "user"
		elif(userChoice == "paper" and botChoice == "scissor"):
			$Label.text = "Bot won"
			turn = "user"
			
		elif(userChoice == "scissor" and botChoice == "paper"):
			$Label.text = "User Won"
			turn = "user"
		elif(userChoice == "scissor" and botChoice == "stone"):
			$Label.text = "Bot won"
			turn = "user"
		elif(userChoice == "scissor" and botChoice == "scissor"):
			$Label.text = "Match Tied"
			turn = "user"
		$Button.visible = true;
		$Button2.visible = true;
		$Button3.visible = true
	
	
	

func _on_button_pressed() -> void:
	if(turn == "user"):
		$Button.visible = false;
		userChoice = "stone"
		turn = "bot"
		$Button2.visible = false
		$Button3.visible = false
		
	


func _on_button_2_pressed() -> void:
	if(turn == "user"):
		$Button.visible = false;
		userChoice = "scissor"
		
		turn = "bot"
		$Button2.visible = false
		$Button3.visible = false


func _on_button_3_pressed() -> void:
	if(turn == "user"):
		$Button.visible = false;
		userChoice = "paper"
		turn = "bot"
		$Button2.visible = false
		$Button3.visible = false
