import 'dart:async';
import 'dart:isolate';

void workerB(SendPort donePort) {
  final inbox = ReceivePort();
  donePort.send(inbox.sendPort);
  inbox.first.then((message) => donePort.send(List<int>.from(message as List)));
}

void workerA(SendPort workerBPort) {
  final data = [1, 2, 3];
  workerBPort.send(data);
  data[0] = 999;
}

Future<void> main() async {
  final control = ReceivePort();
  await Isolate.spawn(workerB, control.sendPort);
  final events = StreamIterator(control);
  await events.moveNext();
  await Isolate.spawn(workerA, events.current as SendPort);
  await events.moveNext();
  print(events.current);
  await events.cancel();
}
