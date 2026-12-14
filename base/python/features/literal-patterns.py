def http_label(code: int) -> str:
    match code:
        case 200:
            return "ok"
        case 404:
            return "not_found"
        case 500:
            return "server_error"
        case _:
            return "other"


for status in (200, 404, 418):
    print(f"{status} -> {http_label(status)}")
