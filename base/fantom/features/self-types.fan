mixin Named {
  abstract Str name()
}

mixin Loggable : Named {
  Str formatLog() {
    return "[${this.name}] ready"
  }

  This self() { return this }
}

class Service : Loggable {
  const Str serviceName
  new make(Str serviceName) { this.serviceName = serviceName }
  override Str name() { return serviceName }
}

class SelfTypes {
  static Void main() {
    service := Service("api").self
    echo(service.formatLog())
  }
}
