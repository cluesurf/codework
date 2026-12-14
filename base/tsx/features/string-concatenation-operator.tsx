const first = "Ada";
const last = "Lovelace";

export const fullName = first + " " + last;

export function concat(left: string, middle: string, right = ""): string {
  return left + middle + right;
}

console.log(fullName);
console.log(concat("Ada", " ", "Lovelace"));
console.log(concat("v", "2"));
