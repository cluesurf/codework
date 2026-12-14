INTERFACE Code;

TYPE
  WordEntry = RECORD
    word: TEXT;
    count: INTEGER;
  END;

  EntryArray = REF ARRAY OF WordEntry;

  FrequencyResult = RECORD
    entries: EntryArray;
    totalWords: INTEGER;
    uniqueWords: INTEGER;
  END;

PROCEDURE CountWords (content: TEXT): FrequencyResult;

END Code.
