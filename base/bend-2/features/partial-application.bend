def format_tag(prefix: String) -> (String -> String):
  lambda text: prefix ++ text

def main() -> String:
  info_log = format_tag("[info] ")
  info_log("ready")
