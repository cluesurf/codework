void main() {
  var counter = 5;
  final before = counter++;
  final after = ++counter;
  print('before=$before after=$after final=$counter');
}
