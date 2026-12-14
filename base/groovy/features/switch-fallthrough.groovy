List<String> permissions(String role) {
    List<String> granted = []
    switch (role) {
        case 'admin':
            granted << 'delete'
        case 'editor':
            granted << 'write'
        case 'viewer':
            granted << 'read'
            break
    }
    return granted
}

assert permissions('admin') == ['delete', 'write', 'read']
assert permissions('viewer') == ['read']
println([permissions('admin'), permissions('viewer')])
