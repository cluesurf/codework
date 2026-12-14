import 'dart:isolate';

void _computeProduct((int, int, SendPort) task) {
  final (left, right, replyPort) = task;
  replyPort.send(left * right);
}

Future<int> sumSpawnedProducts() async {
  final inbox = ReceivePort();
  await Isolate.spawn(_computeProduct, (6, 7, inbox.sendPort));
  await Isolate.spawn(_computeProduct, (3, 5, inbox.sendPort));

  var total = 0;
  var received = 0;
  await for (final result in inbox) {
    total += result as int;
    received++;
    if (received == 2) {
      inbox.close();
    }
  }
  return total;
}

Future<void> main() async {
  print(await sumSpawnedProducts());
}
