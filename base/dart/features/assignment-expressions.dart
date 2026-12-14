int countLongWords(List<String> words) {
  var count = 0;
  var length = 0;
  for (final word in words) {
    if ((length = word.length) > 3) {
      count += length > 0 ? 1 : 0;
    }
  }
  return count;
}

void main() {
  print(countLongWords(['cat', 'apple', 'dog', 'banana']));
  print(countLongWords(['a', 'to', 'be']));
}
