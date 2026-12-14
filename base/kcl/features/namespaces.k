# KCL qualifies imported modules by namespace; records also isolate symbols locally.
csv = {
    format = lambda items: [str] -> str { ",".join(items) }
}

tsv = {
    format = lambda items: [str] -> str { "\t".join(items) }
}

assert csv.format(["a", "b"]) == "a,b"
assert tsv.format(["a", "b"]) == "a\tb"
