MATCH (record:BenchmarkResult {status: 'pass'})
WITH record.language AS language,
     count(record) AS pass_count,
     round(avg(record.median_microseconds), 2) AS average_microseconds,
     round(percentileCont(record.median_microseconds, 0.5), 2) AS median_microseconds
RETURN language, pass_count, average_microseconds, median_microseconds
ORDER BY average_microseconds ASC, language ASC;
