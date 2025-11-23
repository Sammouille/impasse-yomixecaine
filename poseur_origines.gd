@tool
extends Node3D

@export var persos : Array[CharacterBody3D]
@export var origines : Array[Marker3D]

@export_tool_button("Generer PLans", "3D") var generation := setup

var centre_global := Vector3.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	setup()

func setup():
	if origines.size() != persos.size():
		origines.clear()
		
		for i in range(persos.size()):
			var pos1:= persos[i].position
			var pos2: Vector3
			if i < persos.size() - 1:
				pos2 = persos[i+1].position
			else:
				pos2 = persos[0].position
			
			var distance:= pos2 - pos1
			distance.y = 0.0
			var forward:= distance.normalized()
			var centre:= pos1 + forward * distance.length() * 0.5
			
			var nouvelle_origine:= Marker3D.new()
			add_child(nouvelle_origine)
			origines.append(nouvelle_origine)
			nouvelle_origine.position = centre
			nouvelle_origine.basis.z = forward.rotated(Vector3.UP, 0.5*PI)
			nouvelle_origine.basis.x = forward
			nouvelle_origine.basis = nouvelle_origine.basis.orthonormalized()
			nouvelle_origine.owner = get_tree().edited_scene_root

func getCamSpot(plan: int, inter: bool):
	if plan < origines.size():
		if inter:
			return origines[plan].get_child(0)
		else :
			return origines[plan].get_child(1)

func actualiserCentre():
	centre_global = Vector3.ZERO
	var i:= 0
	for perso in persos:
		centre_global += perso.position
		i+=1
	centre_global /= float(i)

func actualiserPlans():
	
	for i in range(persos.size()):
			var pos1:= persos[i].position
			var pos2: Vector3
			if i < persos.size() - 1:
				pos2 = persos[i+1].position
			else:
				pos2 = persos[0].position
			
			var distance:= pos2 - pos1
			distance.y = 0.0
			var forward:= distance.normalized()
			var centre:= pos1 + forward * distance.length() * 0.5
			centre.y = 0.0
			var nouveau_transform := Transform3D()
			nouveau_transform.origin = centre
			nouveau_transform.basis.x = forward
			nouveau_transform.basis.y = Vector3.UP
			nouveau_transform.basis.z = forward.rotated(Vector3.UP, 0.5*PI)
			
			origines[i].transform = nouveau_transform
			
			var pcam1:= Vector3(0, distance.length() * 0.4, -distance.length())
			var pcam2:= Vector3(0, distance.length() * 0.4, distance.length())
			
			if (pcam1 - centre_global).length() > (pcam2 - centre_global).length():
				origines[i].get_child(0).position = pcam2
				origines[i].get_child(0).rotation.y = 0.0
				origines[i].get_child(1).position = pcam1
				origines[i].get_child(1).rotation.y = PI
			else:
				origines[i].get_child(0).position = pcam1
				origines[i].get_child(0).rotation.y = 0.0
				origines[i].get_child(1).position = pcam2
				origines[i].get_child(1).rotation.y = PI

func _process(_delta: float) -> void:
	actualiserPlans()
