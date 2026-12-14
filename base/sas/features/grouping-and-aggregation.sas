proc sql;
    select department,
           count(*) as headcount,
           sum(salary) as totalSalary
    from work.salaries
    group by department
    having calculated totalSalary > 200;
quit;
