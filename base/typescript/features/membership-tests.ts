const allowedRoles: Record<string, true> = Object.assign(Object.create(null), {
  admin: true,
  editor: true,
  viewer: true,
})

export function isAllowedRole(role: string): boolean {
  return role in allowedRoles
}

console.log(isAllowedRole('editor'))
console.log(isAllowedRole('guest'))
