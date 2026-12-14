re 0.1 compact
unit @strings

fn @check_greeting() -> (int, bool) {
  %greeting = "Hello, \"world\"\n"
  %len = text.length(%greeting)
  %ends_lf = text.ends_with(%greeting, "\n")
  return (%len, %ends_lf)
}
