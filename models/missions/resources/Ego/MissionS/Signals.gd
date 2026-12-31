extends Node
# The vehicle script of firmware 2025.45 has no rear lamps of their own, it only
# switches the lamps they were part of. Newer ones switch them: nothing to do then.
const SAME = {
    "Trunk_Bracket_Main_Spatial/Trunk_Spatial/Headlights_Trunk": "Headlights_Rear",
    "Trunk_Bracket_Main_Spatial/Trunk_Spatial/Headlights_Trunk_GLOBAL": "Headlights_Rear_GLOBAL",
    "Left_Turn_Signal_GLOBAL": "Left_Turn_Signal_Rear_GLOBAL",
    "Right_Turn_Signal_GLOBAL": "Right_Turn_Signal_Rear_GLOBAL",
    "Trunk_Bracket_Main_Spatial/Trunk_Spatial/Reverse_Lights_Left": "Trunk_Bracket_Main_Spatial/Trunk_Spatial/Reverse_Lights_Right",
}

# Two physical doors. Either signal on a side may hold that door open.
# This also makes a simultaneous four-door close order independent.
export(float, 0.0, 1.0) var lf = 0.0 setget set_lf
export(float, 0.0, 1.0) var rf = 0.0 setget set_rf
export(float, 0.0, 1.0) var lr = 0.0 setget set_lr
export(float, 0.0, 1.0) var rr = 0.0 setget set_rr

func set_lf(value):
    lf = value
    if is_inside_tree():
        get_parent().get_node("Door_LF_Spatial").rotation_degrees = Vector3( 0, -54, 0 ) * max(lf, lr)

func set_rf(value):
    rf = value
    if is_inside_tree():
        get_parent().get_node("Door_RF_Spatial").rotation_degrees = Vector3( 0, 54, 0 ) * max(rf, rr)

func set_lr(value):
    lr = value
    if is_inside_tree():
        get_parent().get_node("Door_LF_Spatial").rotation_degrees = Vector3( 0, -54, 0 ) * max(lr, lf)

func set_rr(value):
    rr = value
    if is_inside_tree():
        get_parent().get_node("Door_RF_Spatial").rotation_degrees = Vector3( 0, 54, 0 ) * max(rr, rf)

func _ready():
    var car = get_parent()
    if "rearlight_type" in car:
        return
    for path in SAME:
        var from = car.get_node_or_null(path)
        var to = car.get_node_or_null(SAME[path])
        if from == null or to == null:
            continue
        from.connect("visibility_changed", self, "_copy", [from, to])
        _copy(from, to)

func _copy(from, to):
    to.visible = from.visible
