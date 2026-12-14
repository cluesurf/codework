// Rhai denies filesystem and network access unless explicitly registered.
let config = read_config("./config.json");

let net_result = try {
    http_get("https://example.com")
} catch (err) {
    `permission denied: ${err}`
};

print(config);
print(net_result);
