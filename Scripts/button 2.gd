extends button_component 
var spectrum: AudioEffectSpectrumAnalyzerInstance


func _ready() -> void:
	spectrum = AudioServer.get_bus_effect_instance(1, 0) 
func logic():
	var high_spectrum = spectrum.get_magnitude_for_frequency_range(1000, 10000)
	if high_spectrum.x > 0.01: 
		button.modulate = Color.RED
	else: 
		button.modulate = Color.WHITE
	print(high_spectrum)
