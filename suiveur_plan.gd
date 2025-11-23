extends Node3D

var cible: Node3D

@export var vitesse_lineaire:= 1.0
@export var vitesse_angulaire:= 0.3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if cible:
		if cible.global_position != global_position:
			global_position = global_position.slerp(cible.global_position,vitesse_lineaire * delta)
		if cible.global_basis != global_basis:
			var rota = Quaternion(global_basis.orthonormalized())
			var rota_cible = Quaternion(cible.global_basis.orthonormalized())
			
			var nouvelle_rota = rota.slerp(rota_cible, vitesse_angulaire * delta)
			global_basis = Basis(nouvelle_rota)
		


func _onChangementPlan(plan : int, is_inter : bool) -> void:
	cible = %GestionnairePlans.getCamSpot(plan, is_inter)
