module text.literal
exports { @check_greeting }
imports { }
digest "0000000000000000"

fn @check_greeting() -> bool {
bb0:
  %greeting: str = const.str "Hello, \"world\"\n"
  %has_nl: bool = str.ends_with { text=%greeting, suffix=const.str "\n" }
  ret %has_nl
}
