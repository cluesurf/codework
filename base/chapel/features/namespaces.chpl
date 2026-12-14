module csv {
  proc format(items: [] string): string {
    return ",".join(items);
  }
}

module tsv {
  proc format(items: [] string): string {
    return "\t".join(items);
  }
}

module Main {
  import csv;
  import tsv;

  proc main() {
    const fields = ["a", "b"];
    assert(csv.format(fields) == "a,b");
    assert(tsv.format(fields) == "a\tb");
    writeln(csv.format(fields));
    writeln(tsv.format(fields));
  }
}
