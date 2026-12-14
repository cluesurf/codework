interface User {
  profile?: {
    city?: string
  }
}

function cityOf(user: User): string {
  return user.profile?.city ?? 'unknown'
}

console.log(cityOf({ profile: { city: 'Berkeley' } }))
console.log(cityOf({}))
