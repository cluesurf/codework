export namespace csv {
  export function format(values: string[]): string {
    return values.join(",");
  }
}

export namespace tsv {
  export function format(values: string[]): string {
    return values.join("\t");
  }
}

function main(): void {
  console.log(csv.format(["a", "b"]));
  console.log(tsv.format(["a", "b"]));
}

main();
