extends Node3D

var nombre_plan:= 0
var plan_actuel:= 0

var inter := true

signal changement_plan(plan : int, is_inter : bool)

@onready var gest_plan:= %GestionnairePlans

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	nombre_plan = gest_plan.origines.size()
	changement_plan.emit(plan_actuel, inter)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_released("plan_suivant"):
		plan_actuel += 1
		if plan_actuel >= nombre_plan:
			plan_actuel = 0
		changement_plan.emit(plan_actuel, inter)
	elif event.is_action_released("plan_precedent"):
		plan_actuel -= 1
		if plan_actuel < 0:
			plan_actuel = nombre_plan-1
		changement_plan.emit(plan_actuel, inter)
	elif event.is_action_released("inter_exter"):
		inter = !inter
		changement_plan.emit(plan_actuel, inter)
