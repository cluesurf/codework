final cleanupLog = <String>[];

final _handleFinalizer = Finalizer<String>((label) {
  cleanupLog.add(label);
});

class ResourceHandle {
  final String name;

  ResourceHandle(this.name) {
    _handleFinalizer.attach(this, 'released', detach: this);
  }
}

void allocateAndDrop() {
  ResourceHandle? handle = ResourceHandle('socket-1');
  handle = null;
  // Once Dart's garbage collector reclaims handle, _handleFinalizer adds 'released'.
  print(handle);
}

void main() {
  allocateAndDrop();
  print(cleanupLog);
}
