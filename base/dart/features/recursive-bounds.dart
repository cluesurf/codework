class Version implements Comparable<Version> {
  final int major;
  final int minor;

  const Version(this.major, this.minor);

  @override
  int compareTo(Version other) {
    final majorDelta = major.compareTo(other.major);
    return majorDelta != 0 ? majorDelta : minor.compareTo(other.minor);
  }

  @override
  String toString() => 'Version($major, $minor)';
}

T maximum<T extends Comparable<T>>(T first, T second) {
  return first.compareTo(second) >= 0 ? first : second;
}

void main() {
  print(maximum(const Version(1, 9), const Version(2, 1)));
  print(maximum(const Version(3, 0), const Version(3, 0)));
}
