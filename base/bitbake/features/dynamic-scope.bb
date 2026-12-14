# BitBake datastore variables resolve dynamically against the active frame
SCALE = "2"

def scaled(value, d):
    return value * int(d.getVar("SCALE"))

def withScaleTen(value, d):
    localdata = bb.data.createCopy(d)
    localdata.setVar("SCALE", "10")
    return scaled(value, localdata)

python do_check_dynamic_scope() {
    top_result = scaled(4, d)
    rebound_result = withScaleTen(4, d)
    assert top_result == 8
    assert rebound_result == 40
}
addtask check_dynamic_scope
