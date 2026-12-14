export const user = {
  name: 'Ada',
  role: 'admin',
  greet() {
    return `Hello, ${this.name}`
  },
}

export function UserGreeting() {
  return (
    <div data-role={user.role}>
      <span>{user.greet()}</span>
    </div>
  )
}
