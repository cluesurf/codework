export function concat(first: string, second: string, third: string = ""): string {
  return first + second + third;
}

const first: string = "Ada";
const last: string = "Lovelace";
export const fullName: string = first + " " + last;

assert(fullName == "Ada Lovelace");
assert(concat("Ada", " ", "Lovelace") == "Ada Lovelace");
assert(concat("v", "2") == "v2");
