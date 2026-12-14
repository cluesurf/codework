String httpLabel(int code) {
    switch (code) {
        case 200: return 'ok'
        case 404: return 'not_found'
        case 500: return 'server_error'
        default: return 'other'
    }
}

assert httpLabel(200) == 'ok'
assert httpLabel(404) == 'not_found'
assert httpLabel(418) == 'other'
println([httpLabel(200), httpLabel(404), httpLabel(418)])
