primitive Formatter
  fun format_tag(prefix: String, text: String): String =>
    prefix + text

actor Main
  new create(env: Env) =>
    let info_log = Formatter~format_tag("[info] ")
    env.out.print(info_log("ready")) // [info] ready
