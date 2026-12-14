export function permissions(role: 'admin' | 'editor' | 'viewer'): string[] {
  const granted: string[] = []
  switch (role) {
    case 'admin':
      granted.push('delete')
    // fallthrough
    case 'editor':
      granted.push('write')
    // fallthrough
    case 'viewer':
      granted.push('read')
      break
  }
  return granted
}

console.log(permissions('admin'))
console.log(permissions('viewer'))
