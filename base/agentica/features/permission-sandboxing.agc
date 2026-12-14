import Fs from "std/fs"
import Http from "std/http"

# Run with: agentica run --allow-read=./config.json sandbox.agc
def main() -> Void
  case Fs.read_text("./config.json")
  ok(text) -> puts("loaded #{text.size} bytes")
  error(e) -> puts("read denied: #{e.message}")
  end
  case Http.get("https://example.com")
  ok(body) -> puts(body)
  error(e) -> puts("net denied: #{e.message}")
  end
end
