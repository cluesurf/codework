fn http_label(code) {
    switch code {
        200 => "OK",
        404 => "Not Found",
        500 => "Internal Server Error",
        _ => "other",
    }
}

print(http_label(200)); // OK
print(http_label(404)); // Not Found
print(http_label(418)); // other
