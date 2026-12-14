# Starlark runs on a tracing GC host runtime (JVM in Bazel, Go GC in starlark-go)
# that traces active variables and reclaims unreachable cyclic graphs automatically.
def exercise_gc():
    head = {"value": "head", "next": {"value": "middle", "next": {"value": "tail", "next": None}}}
    orphan_a = {"name": "a", "next": None}
    orphan_b = {"name": "b", "next": orphan_a}
    orphan_a["next"] = orphan_b
    orphan_a = None
    orphan_b = None
    return head["next"]["next"]["value"]

print(exercise_gc())  # tail
