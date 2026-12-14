/* A trailing comma continues a REXX clause onto the next line */
say compute_continued_total()
exit 0

compute_continued_total: procedure
  total = 10 +,
          20 +,
          30
  return total
