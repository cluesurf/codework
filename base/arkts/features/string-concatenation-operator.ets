export function concat(first: string, second: string, third: string = ""): string {
  return first + second + third;
}

const first: string = "Ada";
const last: string = "Lovelace";
export const fullName: string = first + " " + last;

console.log(fullName);
console.log(concat("Ada", " ", "Lovelace"));
console.log(concat("v", "2"));
