-- Run with: jac run --allow-read=./config.json app.jac
-- FsRead succeeds on ./config.json while Net is denied at the runtime boundary
load-and-fetch : () ->{FsRead, Net} Text
load-and-fetch() = {
  let cfg = fs.read-text("./config.json")
  let body = net.get("https://example.com")
  cfg ++ body
}
