import 'dart:isolate';

const increment = #increment;

Future<void> _counterActor(SendPort initPort) async {
  final mailbox = ReceivePort();
  initPort.send(mailbox.sendPort);
  var count = 0;
  await for (final message in mailbox) {
    if (message == increment) {
      count++;
    } else if (message case (replyTo: final SendPort replyTo)) {
      replyTo.send(count);
      mailbox.close();
    }
  }
}

Future<void> main() async {
  final ready = ReceivePort();
  await Isolate.spawn(_counterActor, ready.sendPort);
  final actor = await ready.first as SendPort;
  final reply = ReceivePort();
  actor..send(increment)..send(increment);
  actor.send((replyTo: reply.sendPort));
  print(await reply.first);
}
