import 'code.dart';

void main(List<String> args) {
  final requested = args.isNotEmpty ? int.parse(args[0]) : 14;
  print(runBinaryTrees(requested));
}
