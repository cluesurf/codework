func httpLabel(_ code: Int) -> String {
    switch code {
    case 200:
        return "ok"
    case 404:
        return "not_found"
    case 500:
        return "server_error"
    default:
        return "other"
    }
}

print(httpLabel(200))
print(httpLabel(404))
print(httpLabel(418))
