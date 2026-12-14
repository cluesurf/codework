const allowedRoles = ['admin', 'editor', 'viewer']
const allowedMap = Object.assign(Object.create(null), {
  admin: true,
  editor: true,
  viewer: true,
})

function isAllowedRole(role) {
  return allowedRoles.includes(role)
}

console.log(isAllowedRole('editor'), 'editor' in allowedMap)
console.log(isAllowedRole('guest'), 'guest' in allowedMap)
