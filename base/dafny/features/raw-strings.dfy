method Main() {
  var rawPath: string := @"C:\users\ada\notes.txt";
  var escapedPath: string := "C:\\users\\ada\\notes.txt";
  assert rawPath == escapedPath;
  assert |rawPath| == 22;
  print rawPath, "\n";
}
