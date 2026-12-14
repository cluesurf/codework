wordlen(s) {
  extrn char;
  auto i;
  i = 0;
  while (char(s, i) != '*e')
    i++;
  return(i);
}

countLongWords(words, n) {
  auto i, len, total;
  i = total = 0;
  while (i < n) {
    if ((len = wordlen(words[i++])) > 3)
      total++;
  }
  return(total);
}
