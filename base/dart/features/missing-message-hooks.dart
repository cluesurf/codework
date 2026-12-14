class DynamicProxy {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    final raw = invocation.memberName.toString();
    final methodName = raw.substring(8, raw.length - 2);
    final arguments = invocation.positionalArguments.join(', ');
    return 'called:$methodName($arguments)';
  }
}

void main() {
  final dynamic proxy = DynamicProxy();
  print(proxy.fetchUser(42));
  print(proxy.ping());
}
