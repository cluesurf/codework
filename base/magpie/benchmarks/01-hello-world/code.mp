module demo.code
exports { @greeting }
imports { }
digest "0000000000000000"

fn @greeting() -> str {
bb0:
  %msg: str = const.str "Hello, world!"
  ret %msg
}
