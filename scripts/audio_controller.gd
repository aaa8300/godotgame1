extends Node2D

# Exported variable to mute/unmute audio
@export var mute: bool = false

@onready var music_player = $Music
@onready var stomp_player = $FishStomped
@onready var bump_player = $LifeLost
@onready var die_player = $PlayerDies
@onready var time_up_player = $TimeOut
@onready var win_player = $PlayerWins

# This function plays the background music
func play_music():
	if not mute:
		music_player.play()

# This function plays the stomp sound when fish is killed
func play_stomp():
	if not mute:
		stomp_player.play()

# This function plays the bump sound when the player hits a fish
func play_bump():
	if not mute:
		bump_player.play()

# This function plays the death sound when the player dies
func play_die():
	if not mute:
		die_player.play()

# This function plays the time-up sound when time runs out
func play_time_up():
	if not mute:
		time_up_player.play()

# This function plays the win sound when the player wins
func play_win():
	if not mute:
		win_player.play()


#func _ready():
	#if not mute:
		#play_music()  # Start the background music when the game begins
