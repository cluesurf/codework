String cityOf(Map user) {
    return user?.profile?.city ?: 'unknown'
}

assert cityOf([profile: [city: 'Berkeley']]) == 'Berkeley'
assert cityOf([:]) == 'unknown'
assert cityOf(null) == 'unknown'
println([cityOf([profile: [city: 'Berkeley']]), cityOf([:])])
