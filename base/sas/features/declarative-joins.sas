proc sql;
    select p.name, d.dept_name
    from work.people as p
    inner join work.departments as d
        on p.departmentId = d.departmentId
    order by p.id;
quit;
