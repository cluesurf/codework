public function long of_eng_names (ref string as_names[]);
string ls_name
long ll_count = 0

DECLARE emp_cursor CURSOR FOR
    SELECT name
    FROM employees
    WHERE department = 'Eng'
    ORDER BY salary DESC
    USING SQLCA;
OPEN emp_cursor;
FETCH emp_cursor INTO :ls_name;
DO WHILE SQLCA.SQLCode = 0
    ll_count += 1
    as_names[ll_count] = ls_name
    FETCH emp_cursor INTO :ls_name;
LOOP
CLOSE emp_cursor;
RETURN ll_count
end function
