pub fn format_tag(prefix: String, text: String) -> String {
  prefix <> text
}

pub fn demo() -> String {
  let info_log = format_tag("[info] ", _)
  info_log("ready")
}
