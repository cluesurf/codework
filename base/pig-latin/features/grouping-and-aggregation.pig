-- Group salaries by department, aggregate count and sum, then filter > 200
salaries = LOAD 'salaries.tsv' USING PigStorage('\t')
    AS (department:chararray, salary:int);

by_dept = GROUP salaries BY department;
summary = FOREACH by_dept GENERATE
    group AS department,
    COUNT(salaries) AS headcount,
    SUM(salaries.salary) AS total_salary;

high_spend = FILTER summary BY total_salary > 200;
DUMP high_spend;
