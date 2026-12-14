MODULE Code;

IMPORT Text, TextWr, Wr, TextIntTbl, Thread;

PROCEDURE EntryLess (READONLY a, b: WordEntry): BOOLEAN =
BEGIN
  IF a.count # b.count THEN
    RETURN a.count > b.count;
  END;
  RETURN Text.Compare (a.word, b.word) < 0;
END EntryLess;

PROCEDURE MergeSort (arr, scratch: EntryArray; lo, hi: INTEGER) =
VAR
  mid, left, right, dst: INTEGER;
BEGIN
  IF lo >= hi THEN RETURN; END;
  mid := (lo + hi) DIV 2;
  MergeSort (arr, scratch, lo, mid);
  MergeSort (arr, scratch, mid + 1, hi);
  left := lo;
  right := mid + 1;
  dst := lo;
  WHILE (left <= mid) AND (right <= hi) DO
    IF EntryLess (arr[left], arr[right]) THEN
      scratch[dst] := arr[left];
      INC (left);
    ELSE
      scratch[dst] := arr[right];
      INC (right);
    END;
    INC (dst);
  END;
  WHILE left <= mid DO
    scratch[dst] := arr[left];
    INC (left);
    INC (dst);
  END;
  WHILE right <= hi DO
    scratch[dst] := arr[right];
    INC (right);
    INC (dst);
  END;
  FOR i := lo TO hi DO
    arr[i] := scratch[i];
  END;
END MergeSort;

PROCEDURE CountWords (content: TEXT): FrequencyResult =
<* FATAL Wr.Failure, Thread.Alerted *>
VAR
  tbl := NEW (TextIntTbl.Default).init (1024);
  wr := TextWr.New ();
  hasChars: BOOLEAN := FALSE;
  total: INTEGER := 0;
  len := Text.Length (content);
  ch: CHAR;
  codeVal: INTEGER;
  word: TEXT;
  existing: INTEGER;
  unique: INTEGER;
  entries, scratch: EntryArray;
  iter: TextIntTbl.Iterator;
  idx: INTEGER := 0;
  res: FrequencyResult;

  PROCEDURE FlushWord () =
  BEGIN
    word := TextWr.ToText (wr);
    hasChars := FALSE;
    INC (total);
    IF tbl.get (word, existing) THEN
      EVAL tbl.put (word, existing + 1);
    ELSE
      EVAL tbl.put (word, 1);
    END;
  END FlushWord;

BEGIN
  FOR i := 0 TO len - 1 DO
    ch := Text.GetChar (content, i);
    codeVal := ORD (ch);
    IF (codeVal >= 65) AND (codeVal <= 90) THEN
      Wr.PutChar (wr, VAL (codeVal + 32, CHAR));
      hasChars := TRUE;
    ELSIF (codeVal >= 97) AND (codeVal <= 122) THEN
      Wr.PutChar (wr, ch);
      hasChars := TRUE;
    ELSIF hasChars THEN
      FlushWord ();
    END;
  END;
  IF hasChars THEN
    FlushWord ();
  END;

  unique := tbl.size ();
  entries := NEW (EntryArray, unique);
  iter := tbl.iterate ();
  WHILE iter.next (word, existing) DO
    entries[idx] := WordEntry {word, existing};
    INC (idx);
  END;

  IF unique > 1 THEN
    scratch := NEW (EntryArray, unique);
    MergeSort (entries, scratch, 0, unique - 1);
  END;

  res.entries := entries;
  res.totalWords := total;
  res.uniqueWords := unique;
  RETURN res;
END CountWords;

BEGIN
END Code.
