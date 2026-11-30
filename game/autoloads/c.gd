@tool
extends "res://addons/popochiu/engine/interfaces/i_character.gd"

# classes ----
const PCPlayer := preload("res://game/characters/player/character_player.gd")
const PCMother := preload("res://game/characters/mother/character_mother.gd")
const PCNeighbour := preload("res://game/characters/neighbour/character_neighbour.gd")
const PCElder := preload("res://game/characters/elder/character_elder.gd")
# ---- classes

# nodes ----
var Player: PCPlayer : get = get_Player
var Mother: PCMother : get = get_Mother
var Neighbour: PCNeighbour : get = get_Neighbour
var Elder: PCElder : get = get_Elder
# ---- nodes

# functions ----
func get_Player() -> PCPlayer: return get_runtime_character("Player")
func get_Mother() -> PCMother: return get_runtime_character("Mother")
func get_Neighbour() -> PCNeighbour: return get_runtime_character("Neighbour")
func get_Elder() -> PCElder: return get_runtime_character("Elder")
# ---- functions

