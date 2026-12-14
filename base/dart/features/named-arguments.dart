String connect({
  required String host,
  required int port,
  required bool tls,
}) {
  final scheme = tls ? 'https' : 'http';
  return '$scheme://$host:$port';
}

void main() {
  print(connect(tls: true, port: 443, host: 'example.com'));
}
