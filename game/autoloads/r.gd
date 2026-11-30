@tool
extends "res://addons/popochiu/engine/interfaces/i_room.gd"

# classes ----
const PRMain := preload("res://game/rooms/main/room_main.gd")
const PROnBed := preload("res://game/rooms/on_bed/room_on_bed.gd")
const PRBedroom := preload("res://game/rooms/bedroom/room_bedroom.gd")
const PRHall := preload("res://game/rooms/hall/room_hall.gd")
const PRStorageroom := preload("res://game/rooms/storageroom/room_storageroom.gd")
const PR4Yard := preload("res://game/rooms/4_yard/room_4_yard.gd")
const PR5Yard := preload("res://game/rooms/5_yard/room_5_yard.gd")
const PRTableBedroom := preload("res://game/rooms/table_bedroom/room_table_bedroom.gd")
const PRDiningTable := preload("res://game/rooms/dining_table/room_dining_table.gd")
const PRCellar := preload("res://game/rooms/cellar/room_cellar.gd")
const PRBreaking := preload("res://game/rooms/breaking/room_breaking.gd")
const PRRoof := preload("res://game/rooms/roof/room_roof.gd")
const PRShelf := preload("res://game/rooms/shelf/room_shelf.gd")
const PRCoop := preload("res://game/rooms/coop/room_coop.gd")
const PRGarden := preload("res://game/rooms/garden/room_garden.gd")
const PRCookingShed := preload("res://game/rooms/cooking_shed/room_cooking_shed.gd")
const PRTrees := preload("res://game/rooms/trees/room_trees.gd")
const PREclipse := preload("res://game/rooms/eclipse/room_eclipse.gd")
# ---- classes

# nodes ----
var Main: PRMain : get = get_Main
var OnBed: PROnBed : get = get_OnBed
var Bedroom: PRBedroom : get = get_Bedroom
var Hall: PRHall : get = get_Hall
var Storageroom: PRStorageroom : get = get_Storageroom
var R4Yard: PR4Yard : get = get_4Yard
var R5Yard: PR5Yard : get = get_5Yard
var TableBedroom: PRTableBedroom : get = get_TableBedroom
var DiningTable: PRDiningTable : get = get_DiningTable
var Cellar: PRCellar : get = get_Cellar
var Breaking: PRBreaking : get = get_Breaking
var Roof: PRRoof : get = get_Roof
var Shelf: PRShelf : get = get_Shelf
var Coop: PRCoop : get = get_Coop
var Garden: PRGarden : get = get_Garden
var CookingShed: PRCookingShed : get = get_CookingShed
var Trees: PRTrees : get = get_Trees
var Eclipse: PREclipse : get = get_Eclipse
# ---- nodes

# functions ----
func get_Main() -> PRMain: return get_runtime_room("Main")
func get_OnBed() -> PROnBed: return get_runtime_room("OnBed")
func get_Bedroom() -> PRBedroom: return get_runtime_room("Bedroom")
func get_Hall() -> PRHall: return get_runtime_room("Hall")
func get_Storageroom() -> PRStorageroom: return get_runtime_room("Storageroom")
func get_4Yard() -> PR4Yard: return get_runtime_room("4Yard")
func get_5Yard() -> PR5Yard: return get_runtime_room("5Yard")
func get_TableBedroom() -> PRTableBedroom: return get_runtime_room("TableBedroom")
func get_DiningTable() -> PRDiningTable: return get_runtime_room("DiningTable")
func get_Cellar() -> PRCellar: return get_runtime_room("Cellar")
func get_Breaking() -> PRBreaking: return get_runtime_room("Breaking")
func get_Roof() -> PRRoof: return get_runtime_room("Roof")
func get_Shelf() -> PRShelf: return get_runtime_room("Shelf")
func get_Coop() -> PRCoop: return get_runtime_room("Coop")
func get_Garden() -> PRGarden: return get_runtime_room("Garden")
func get_CookingShed() -> PRCookingShed: return get_runtime_room("CookingShed")
func get_Trees() -> PRTrees: return get_runtime_room("Trees")
func get_Eclipse() -> PREclipse: return get_runtime_room("Eclipse")
# ---- functions

