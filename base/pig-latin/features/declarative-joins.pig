-- Declarative inner join of people and departments ordered by person id
people = LOAD 'people.tsv' USING PigStorage('\t')
    AS (id:int, name:chararray, department_id:int);
departments = LOAD 'departments.tsv' USING PigStorage('\t')
    AS (id:int, name:chararray);

joined = JOIN people BY department_id, departments BY id;
sorted = ORDER joined BY people::id ASC;
result = FOREACH sorted GENERATE
    people::name AS person_name,
    departments::name AS department_name;

DUMP result;
