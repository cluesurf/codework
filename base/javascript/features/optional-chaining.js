function cityOf(user) {
  return user?.profile?.city ?? 'unknown'
}

console.log(cityOf({ profile: { city: 'Berkeley' } }))
console.log(cityOf({}))
