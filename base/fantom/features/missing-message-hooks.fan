class DynamicProxy {
  override Obj? trap(Str name, Obj?[]? args := null) {
    joined := args != null ? args.join(",") : ""
    return "called:$name($joined)"
  }
}

class MissingMessageHooks {
  static Void main() {
    proxy := DynamicProxy()
    echo(proxy->fetchUser(42))
    echo(proxy->ping())
  }
}
