object csv {
    shared String format([String*] items) => ",".join(items);
}

object tsv {
    shared String format([String*] items) => "\t".join(items);
}

shared void run() {
    print(csv.format(["a", "b"]));
    print(tsv.format(["a", "b"]));
}
