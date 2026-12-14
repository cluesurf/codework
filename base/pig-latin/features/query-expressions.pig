-- Filter engineering employees, sort by salary descending, and project names
employees = LOAD 'employees.tsv' USING PigStorage('\t')
    AS (name:chararray, department:chararray, salary:int);

eng = FILTER employees BY department == 'Eng';
ranked = ORDER eng BY salary DESC;
names = FOREACH ranked GENERATE name;

-- Produces ('Ada'), ('Cam')
DUMP names;
