data work.dept_totals(keep=department deptTotal);
    set work.dept_sales;
    by department;
    if first.department then deptTotal = 0;
    deptTotal + amount;
    if last.department then output;
run;
