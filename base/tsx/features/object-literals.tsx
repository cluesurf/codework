export const user = {
  name: "Ada",
  role: "admin",
  greet(): string {
    return `Hello, ${this.name}`;
  },
};

console.log(user.greet());
console.log(user.role);
