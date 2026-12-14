class Report {
  int computeCount = 0;

  late final String summary = _buildSummary();

  String _buildSummary() {
    computeCount++;
    return 'total=42';
  }
}

void main() {
  final report = Report();
  print('before=${report.computeCount}');
  final firstRead = report.summary;
  final secondRead = report.summary;
  print('first=$firstRead second=$secondRead count=${report.computeCount}');
}
