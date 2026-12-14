boolean isAllowedRole(String role) {
    return role in ['admin', 'editor', 'viewer']
}

assert isAllowedRole('editor')
assert !isAllowedRole('guest')
println([isAllowedRole('editor'), isAllowedRole('guest')])
