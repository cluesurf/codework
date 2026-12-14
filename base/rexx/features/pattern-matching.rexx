/* REXX uses SELECT / WHEN / OTHERWISE for multi-way classification */
say classify_score(100)
say classify_score(88)
say classify_score(65)
say classify_score(42)
exit 0

classify_score: procedure
  parse arg score
  select
    when score = 100 then return "perfect"
    when score >= 80 & score <= 99 then return "strong"
    when score >= 60 & score <= 79 then return "passing"
    otherwise return "retry"
  end
