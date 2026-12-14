// pubspec.yaml pins: helper_lib: ^1.0.0
// Generate pubspec.lock with: dart pub get
// Reproduce exact locked versions and SHA-256 hashes with:
// dart pub get --enforce-lockfile

String lockedSummary(String packageName, String version) {
  return '$packageName@$version (locked)';
}

void main() {
  print(lockedSummary('helper_lib', '1.0.0'));
}
