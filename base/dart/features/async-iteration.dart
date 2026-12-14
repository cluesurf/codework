Stream<int> countUp(int limit) async* {
  for (var step = 1; step <= limit; step++) {
    await Future<void>.delayed(Duration.zero);
    yield step;
  }
}

Future<int> sumAsyncStream(int limit) async {
  var total = 0;
  await for (final value in countUp(limit)) {
    total += value;
  }
  return total;
}

Future<void> main() async {
  print(await sumAsyncStream(3));
  print(await sumAsyncStream(0));
}
