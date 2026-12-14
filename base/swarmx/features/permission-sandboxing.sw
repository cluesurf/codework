module sandbox_demo

// Run with: swarmx run sandbox_demo.sw --allow-read=./config.json
// Reading ./config.json succeeds; the omitted --allow-net denies the HTTP call.
pub def main() -> string uses [fs.read, net] {
    let cfg = fs.read_text("./config.json")
    let remote = net.get("https://example.com")
    return cfg + remote
}
