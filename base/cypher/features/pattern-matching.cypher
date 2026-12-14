UNWIND [100, 88, 65, 42] AS score
WITH score,
  CASE
    WHEN score = 100 THEN "perfect"
    WHEN score >= 80 AND score <= 99 THEN "strong"
    WHEN score >= 60 AND score <= 79 THEN "passing"
    ELSE "retry"
  END AS classification
RETURN score, classification;
