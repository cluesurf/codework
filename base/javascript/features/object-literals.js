const user = {
  name: 'Ada',
  role: 'admin',
  greet() {
    return `Hello, ${this.name}`
  },
}

console.log(user.greet())
console.log(user.role)
