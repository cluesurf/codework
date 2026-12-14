-- Left outer join keeps departments with zero matching people
departments = LOAD 'departments.tsv' USING PigStorage('\t')
    AS (id:int, name:chararray);
people = LOAD 'people.tsv' USING PigStorage('\t')
    AS (id:int, name:chararray, department_id:int);

joined = JOIN departments BY id LEFT OUTER, people BY department_id;
result = FOREACH joined GENERATE
    departments::name AS department,
    people::name AS employee;

-- Unmatched 'Legal' appears with NULL employee
DUMP result;
