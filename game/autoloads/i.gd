@tool
extends "res://addons/popochiu/engine/interfaces/i_inventory.gd"

# classes ----
const PIIRice := preload("res://game/inventory_items/rice/inventory_item_rice.gd")
const PIIWater := preload("res://game/inventory_items/water/inventory_item_water.gd")
const PIIChicken := preload("res://game/inventory_items/chicken/inventory_item_chicken.gd")
const PIIVeggie := preload("res://game/inventory_items/veggie/inventory_item_veggie.gd")
const PIIRiceVase := preload("res://game/inventory_items/rice_vase/inventory_item_rice_vase.gd")
const PIIRicePot := preload("res://game/inventory_items/rice_pot/inventory_item_rice_pot.gd")
const PIISoupPot := preload("res://game/inventory_items/soup_pot/inventory_item_soup_pot.gd")
const PIIAxe := preload("res://game/inventory_items/axe/inventory_item_axe.gd")
const PIILog := preload("res://game/inventory_items/log/inventory_item_log.gd")
const PIIPlank := preload("res://game/inventory_items/plank/inventory_item_plank.gd")
const PIIHammer := preload("res://game/inventory_items/hammer/inventory_item_hammer.gd")
const PIIHay := preload("res://game/inventory_items/hay/inventory_item_hay.gd")
const PIIOracle := preload("res://game/inventory_items/oracle/inventory_item_oracle.gd")
const PIIOracleHot := preload("res://game/inventory_items/oracle_hot/inventory_item_oracle_hot.gd")
const PIITorch := preload("res://game/inventory_items/torch/inventory_item_torch.gd")
const PIITorchLit := preload("res://game/inventory_items/torch_lit/inventory_item_torch_lit.gd")
const PIIRiceStorer := preload("res://game/inventory_items/rice_storer/inventory_item_rice_storer.gd")
const PIIFragments := preload("res://game/inventory_items/fragments/inventory_item_fragments.gd")
const PIIBowls := preload("res://game/inventory_items/bowls/inventory_item_bowls.gd")
const PIIPot := preload("res://game/inventory_items/pot/inventory_item_pot.gd")
const PIIClay := preload("res://game/inventory_items/clay/inventory_item_clay.gd")
const PIIFruit := preload("res://game/inventory_items/fruit/inventory_item_fruit.gd")
const PIIEgg := preload("res://game/inventory_items/egg/inventory_item_egg.gd")
const PIIDetector := preload("res://game/inventory_items/detector/inventory_item_detector.gd")
# ---- classes

# nodes ----
var Rice: PIIRice : get = get_Rice
var Water: PIIWater : get = get_Water
var Chicken: PIIChicken : get = get_Chicken
var Veggie: PIIVeggie : get = get_Veggie
var RiceVase: PIIRiceVase : get = get_RiceVase
var RicePot: PIIRicePot : get = get_RicePot
var SoupPot: PIISoupPot : get = get_SoupPot
var Axe: PIIAxe : get = get_Axe
var Log: PIILog : get = get_Log
var Plank: PIIPlank : get = get_Plank
var Hammer: PIIHammer : get = get_Hammer
var Hay: PIIHay : get = get_Hay
var Oracle: PIIOracle : get = get_Oracle
var OracleHot: PIIOracleHot : get = get_OracleHot
var Torch: PIITorch : get = get_Torch
var TorchLit: PIITorchLit : get = get_TorchLit
var RiceStorer: PIIRiceStorer : get = get_RiceStorer
var Fragments: PIIFragments : get = get_Fragments
var Bowls: PIIBowls : get = get_Bowls
var Pot: PIIPot : get = get_Pot
var Clay: PIIClay : get = get_Clay
var Fruit: PIIFruit : get = get_Fruit
var Egg: PIIEgg : get = get_Egg
var Detector: PIIDetector : get = get_Detector
# ---- nodes

# functions ----
func get_Rice() -> PIIRice: return get_item_instance("Rice")
func get_Water() -> PIIWater: return get_item_instance("Water")
func get_Chicken() -> PIIChicken: return get_item_instance("Chicken")
func get_Veggie() -> PIIVeggie: return get_item_instance("Veggie")
func get_RiceVase() -> PIIRiceVase: return get_item_instance("RiceVase")
func get_RicePot() -> PIIRicePot: return get_item_instance("RicePot")
func get_SoupPot() -> PIISoupPot: return get_item_instance("SoupPot")
func get_Axe() -> PIIAxe: return get_item_instance("Axe")
func get_Log() -> PIILog: return get_item_instance("Log")
func get_Plank() -> PIIPlank: return get_item_instance("Plank")
func get_Hammer() -> PIIHammer: return get_item_instance("Hammer")
func get_Hay() -> PIIHay: return get_item_instance("Hay")
func get_Oracle() -> PIIOracle: return get_item_instance("Oracle")
func get_OracleHot() -> PIIOracleHot: return get_item_instance("OracleHot")
func get_Torch() -> PIITorch: return get_item_instance("Torch")
func get_TorchLit() -> PIITorchLit: return get_item_instance("TorchLit")
func get_RiceStorer() -> PIIRiceStorer: return get_item_instance("RiceStorer")
func get_Fragments() -> PIIFragments: return get_item_instance("Fragments")
func get_Bowls() -> PIIBowls: return get_item_instance("Bowls")
func get_Pot() -> PIIPot: return get_item_instance("Pot")
func get_Clay() -> PIIClay: return get_item_instance("Clay")
func get_Fruit() -> PIIFruit: return get_item_instance("Fruit")
func get_Egg() -> PIIEgg: return get_item_instance("Egg")
func get_Detector() -> PIIDetector: return get_item_instance("Detector")
# ---- functions

