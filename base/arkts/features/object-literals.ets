export interface User {
  name: string;
  role: string;
  greet: () => string;
}

export const user: User = {
  name: "Ada",
  role: "admin",
  greet: (): string => "Hello, Ada",
};

console.log(user.greet());
console.log(user.role);
