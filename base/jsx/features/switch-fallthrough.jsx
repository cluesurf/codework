export function permissions(role) {
  const granted = []
  switch (role) {
    case 'admin':
      granted.push('delete')
    case 'editor':
      granted.push('write')
    case 'viewer':
      granted.push('read')
      break
    default:
      break
  }
  return granted
}
