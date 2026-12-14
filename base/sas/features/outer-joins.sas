proc sql;
    select d.dept_name, p.name
    from work.departments as d
    left join work.people as p
        on d.departmentId = p.departmentId
    order by d.departmentId;
quit;
