MATCH (record:BenchmarkResult)
WHERE record.status = 'pass'
  AND record.median_microseconds < 50000
RETURN record.language AS language,
       record.benchmark AS benchmark,
       record.median_microseconds AS median_microseconds
ORDER BY median_microseconds ASC, language ASC, benchmark ASC;
