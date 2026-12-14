namespace csv {
  export function format(values: Array<string>): string {
    return values.join(",");
  }
}

namespace tsv {
  export function format(values: Array<string>): string {
    return values.join("\t");
  }
}

export function runNamespaceFormat(): Array<string> {
  const row: Array<string> = ["a", "b"];
  return [csv.format(row), tsv.format(row)];
}

const formatted = runNamespaceFormat();
assert(formatted[0] == "a,b");
assert(formatted[1] == "a\tb");
