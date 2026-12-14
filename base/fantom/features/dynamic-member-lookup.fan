class JsonBag {
  private [Str:Str] values

  new make([Str:Str] values) {
    this.values = values
  }

  override Obj? trap(Str name, Obj?[]? args := null) {
    return values[name]
  }
}

class DynamicMemberLookup {
  static Void main() {
    bag := JsonBag(["host": "localhost"])
    echo(bag->host)
    echo(bag->missing)
  }
}
