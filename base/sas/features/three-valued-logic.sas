proc fedsql;
    select name, bonus,
           (null = null) as eq_null,
           (null and false) as null_and_false,
           (null or true) as null_or_true
    from work.staff
    where bonus <> 10;
quit;
