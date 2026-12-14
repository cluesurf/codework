# BitBake scopes class exports by prefix and supports namespaced Python helpers
def csv_format(items):
    return ",".join(items)

def tsv_format(items):
    return "\t".join(items)

python do_main() {
    from types import SimpleNamespace

    csv = SimpleNamespace(format=csv_format)
    tsv = SimpleNamespace(format=tsv_format)

    csv_line = csv.format(["a", "b"])
    tsv_line = tsv.format(["a", "b"])
    assert csv_line == "a,b"
    assert tsv_line == "a\tb"
    bb.note(f"csv={csv_line} tsv={tsv_line}")
}
addtask main
