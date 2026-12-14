primitive PlatformPath
  fun platform_sep(): String =>
    ifdef windows then
      "\\"
    else
      "/"
    end

actor Main
  new create(env: Env) =>
    env.out.print(PlatformPath.platform_sep())
