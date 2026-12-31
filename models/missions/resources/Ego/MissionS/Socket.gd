extends MeshInstance
# The same wheel (or caliper) scene may be requested for all four corners.
# The car rotates the wheel sockets independently of the brake sockets.
export(Mesh) var lf
export(Mesh) var rf
export(Mesh) var lr
export(Mesh) var rr

func _ready():
    var socket = get_parent().get_parent()
    if socket == null:
        return
    if "_LF_" in socket.name:
        mesh = lf
    elif "_LR_" in socket.name:
        mesh = lr
    elif "_RR_" in socket.name:
        mesh = rr
    else:
        mesh = rf
