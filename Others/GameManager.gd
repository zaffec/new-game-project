extends Node

# variables for basic functions

@onready var respawn_pos = Vector2(0,0)
@onready var key_touched = 00
@onready var mushroom_touched = false

# the text for the signs

@onready var signs = {1: "Arrow keys to move", 2: "Avoid spikes \n Doube-jump", 3: "D to dash", 4 : "Find the key to unlock"}
