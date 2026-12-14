use tool fs.read as ReadFile
use tool http.get as HttpGet

grant ReadFile allow_read "./config.json"

cell loadAndFetch() -> result[String, String] / {ReadFile, HttpGet}
  let config = perform ReadFile.call("./config.json")
  # Denied at runtime boundary because HttpGet has no network grant
  let body = perform HttpGet.call("https://example.com")
  return ok(config + body)
end
