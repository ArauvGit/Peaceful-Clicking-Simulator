extends button_component 

func button_signal(): 
	button_logic()
	button_squish()
	button.update_score.emit(1 + click_adder)
