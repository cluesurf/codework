SORT CASES BY dept_id.
MATCH FILES
  FILE='people.sav'
  /TABLE='departments.sav'
  /BY dept_id
  /IN=matched.
SELECT IF matched.
SORT CASES BY person_id.
LIST VARIABLES=name dept_name.
EXECUTE.
