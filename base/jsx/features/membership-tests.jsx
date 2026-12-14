const allowedRoles = ['admin', 'editor', 'viewer']

export function isAllowedRole(role) {
  return allowedRoles.includes(role)
}

export function RoleBadge({ role }) {
  return <span data-allowed={isAllowedRole(role)}>{role}</span>
}
