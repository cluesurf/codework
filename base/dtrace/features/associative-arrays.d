/* Built-in string-keyed associative array with in-place updates */
BEGIN
{
    scores["ada"] = 95;
    scores["lin"] = 88;
    scores["sam"] = 91;

    scores["lin"] = 92;
    printf("scores[\"lin\"] = %d\n", scores["lin"]);
    exit(0);
}
