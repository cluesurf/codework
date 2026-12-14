function permissions(role) {
  const grants = []
  switch (role) {
    case 'admin':
      grants.push('delete')
    case 'editor':
      grants.push('write')
    case 'viewer':
      grants.push('read')
      break
    default:
      break
  }
  return grants
}

console.log(permissions('admin'))
console.log(permissions('viewer'))
