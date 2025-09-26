extends Node

var score: int = 0
var is_paused: bool = false

var POLE := preload("uid://bgdmmjxum1pot")
var spawn_timer: Timer

func _ready():
	spawn_timer = Timer.new()
	spawn_timer.wait_time = 4.0
	spawn_timer.timeout.connect(_spawn_pole)
	add_child(spawn_timer)
	spawn_timer.start()
	style_ui()

func _input(event):
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://Scenes/menu.tscn")

func style_ui():
	var esc_btn = get_node("/root/Main/UI/EscButton")
	esc_btn.add_theme_font_override("font", load("res://Fonts/FutureMillennium.ttf"))
	esc_btn.add_theme_font_size_override("font_size", 20)
	esc_btn.add_theme_color_override("font_color", Color.WHITE)
	esc_btn.modulate = Color.RED
	esc_btn.custom_minimum_size = Vector2(80, 40)
	esc_btn.focus_mode = Control.FOCUS_NONE
	
	var score_label = get_node("/root/Main/UI/ScoreLabel")
	score_label.add_theme_font_override("font", load("res://Fonts/FutureMillennium.ttf"))
	score_label.add_theme_font_size_override("font_size", 24)
	score_label.add_theme_color_override("font_color", Color.YELLOW)
	
	var pause_btn = get_node("/root/Main/UI/PauseButton")
	pause_btn.add_theme_font_override("font", load("res://Fonts/FutureMillennium.ttf"))
	pause_btn.add_theme_font_size_override("font_size", 16)
	pause_btn.add_theme_color_override("font_color", Color.WHITE)
	pause_btn.modulate = Color.CYAN
	pause_btn.process_mode = Node.PROCESS_MODE_ALWAYS
	pause_btn.focus_mode = Control.FOCUS_NONE

func _spawn_pole():
	var pole_instance = POLE.instantiate()
	pole_instance.position.x = 600
	pole_instance.position.y = randf_range(-200, 200)
	get_tree().current_scene.add_child(pole_instance)

func AddScore():
	score += 1
	print("Your Score is {s}!".format({'s': score}))
	update_score_display()

func update_score_display():
	var score_label = get_node("/root/Main/UI/ScoreLabel")
	score_label.text = "Score: " + str(score)

func _on_pause_button_pressed():
	is_paused = !is_paused
	get_tree().paused = is_paused
	var pause_btn = get_node("/root/Main/UI/PauseButton")
	if is_paused:
		pause_btn.text = "RESUME"
		pause_btn.modulate = Color.LIGHT_GREEN
	else:
		pause_btn.text = "PAUSE"
		pause_btn.modulate = Color.CYAN

func _on_esc_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")

func start_death_sequence():
	spawn_timer.stop()
	await get_tree().create_timer(1).timeout
	play_death_animation()

func play_death_animation():
	var bird = get_node("/root/Main/Bird")
	var camera_pos = bird.global_position
	
	var overlay = ColorRect.new()
	overlay.color = Color.BLACK
	overlay.size = Vector2(2000, 1200)
	overlay.position = Vector2(camera_pos.x - 1000, camera_pos.y - 600)
	get_tree().current_scene.add_child(overlay)
	
	var font = load("res://Fonts/FutureMillennium Black.ttf")
	var label = Label.new()
	label.text = ""
	label.add_theme_font_override("font", font)
	label.add_theme_font_size_override("font_size", 48)
	label.add_theme_color_override("font_color", Color.RED)
	label.position = Vector2(camera_pos.x - 200, camera_pos.y - 24)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	get_tree().current_scene.add_child(label)
	
	var full_text = "YOU DIED"
	for i in range(full_text.length()):
		label.text += full_text[i]
		await get_tree().create_timer(0.1).timeout
	
	# Add subheading
	var sublabel = Label.new()
	sublabel.text = ""
	sublabel.add_theme_font_override("font", font)
	sublabel.add_theme_font_size_override("font_size", 32)
	sublabel.add_theme_color_override("font_color", Color.WHITE)
	sublabel.position = Vector2(camera_pos.x - 200, camera_pos.y + 40)
	sublabel.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	get_tree().current_scene.add_child(sublabel)
	
	if is_inside_tree():
		await get_tree().create_timer(0.5).timeout
	
	var sub_text = "re-initiating"
	for i in range(sub_text.length()):
		if not is_inside_tree():
			return
		sublabel.text += sub_text[i]
		await get_tree().create_timer(0.08).timeout
	
	if is_inside_tree():
		await get_tree().create_timer(1.5).timeout
		get_tree().reload_current_scene()
