MACHINE ReportFormatter
INCLUDES
  csv.Format,
  tsv.Format
OPERATIONS
  csvOut, tsvOut <-- formatBoth(x) =
  PRE x : STRING
  THEN
    csvOut <-- csv.format(x) ||
    tsvOut <-- tsv.format(x)
  END
END
