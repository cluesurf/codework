/* Lock-free aggregations group salaries by department with count() and sum() */
BEGIN
{
    @headcount["Eng"] = count(); @total["Eng"] = sum(100);
    @headcount["Eng"] = count(); @total["Eng"] = sum(140);
    @headcount["Ops"] = count(); @total["Ops"] = sum(90);
    @headcount["Ops"] = count(); @total["Ops"] = sum(110);

    printa("%-6s count=%@d total=%@d\n", @headcount, @total);
    exit(0);
}
