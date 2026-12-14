import taichi as ti

ti.init(arch=ti.cpu)
call_counter = 0

def get_index() -> int:
    global call_counter
    call_counter += 1
    return 1

def bump_slot(counts, index_fn):
    counts[index_fn()] += 5

counts = ti.field(dtype=ti.i32, shape=3)
for idx, val in enumerate([10, 20, 30]):
    counts[idx] = val
bump_slot(counts, get_index)
print(counts[1], call_counter)
