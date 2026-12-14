export interface User {
  profile?: {
    city?: string
  }
}

export function cityOf(user: User): string {
  return user.profile?.city ?? 'unknown'
}

console.log(cityOf({ profile: { city: 'Berkeley' } }))
console.log(cityOf({}))
