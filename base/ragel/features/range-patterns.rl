const char *grade(int score) {
  int cs = 0; const char *letter = "C";
  const int *p = &score, *pe = p + 1;
  %%{
    machine grade_ranges;
    alphtype int;
    main := 90..100 @{ letter = "A"; }
          | 80..89 @{ letter = "B"; }
          | 0..79 @{ letter = "C"; };
    write data;
    write init;
    write exec;
  }%%
  return letter;
}
