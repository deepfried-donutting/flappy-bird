extends Control

func _ready():
	style_menu()

func style_menu():
	# Style background with gradient
	var bg = $Background
	var gradient = Gradient.new()
	gradient.add_point(0.0, Color(0.2, 0.4, 0.8, 1.0))
	gradient.add_point(1.0, Color(0.1, 0.1, 0.3, 1.0))
	var gradient_texture = GradientTexture2D.new()
	gradient_texture.gradient = gradient
	gradient_texture.fill_from = Vector2(0, 0)
	gradient_texture.fill_to = Vector2(0, 1)
	bg.texture = gradient_texture
	
	# Style title
	var title = $Title
	title.add_theme_font_override("font", load("res://Fonts/FutureMillennium Black.ttf"))
	title.add_theme_font_size_override("font_size", 36)
	title.add_theme_color_override("font_color", Color.YELLOW)
	title.add_theme_color_override("font_shadow_color", Color.BLACK)
	title.add_theme_constant_override("shadow_offset_x", 3)
	title.add_theme_constant_override("shadow_offset_y", 3)
	
	# Style credit line
	var credit = $Credit
	credit.add_theme_font_override("font", load("res://Fonts/GaMaamli-Regular.ttf"))
	credit.add_theme_font_size_override("font_size", 18)
	credit.add_theme_color_override("font_color", Color(0.4, 0.4, 0.4, 0.9))
	credit.add_theme_color_override("font_shadow_color", Color.BLACK)
	credit.add_theme_constant_override("shadow_offset_x", 1)
	credit.add_theme_constant_override("shadow_offset_y", 1)
	
	# Style buttons
	var play_btn = $ButtonContainer/PlayButton
	var quit_btn = $ButtonContainer/QuitButton
	
	for btn in [play_btn, quit_btn]:
		btn.add_theme_font_override("font", load("res://Fonts/FutureMillennium.ttf"))
		btn.add_theme_font_size_override("font_size", 32)
		btn.add_theme_color_override("font_color", Color.WHITE)
		btn.custom_minimum_size = Vector2(240, 60)
	
	play_btn.modulate = Color.GREEN
	quit_btn.modulate = Color.RED
	
	$ButtonContainer.add_theme_constant_override("separation", 20)

func _on_play_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/main.tscn")

func _on_quit_button_pressed():
	get_tree().quit()
