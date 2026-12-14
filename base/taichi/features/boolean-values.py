import taichi as ti

ti.init(arch=ti.cpu)
is_ready = True
has_error = False
can_run = is_ready and not has_error
blocked = (not is_ready) or has_error
print(can_run, blocked, type(is_ready) is bool, type(1) is bool)
