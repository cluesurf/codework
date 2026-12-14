/* Predicate-guarded probe clauses match log prefixes independently */
#pragma D option quiet

log_app$target:::event
/strstr(copyinstr(arg0), "ERROR") == copyinstr(arg0)/
{
    @error_count = count();
}

log_app$target:::event
/strstr(copyinstr(arg0), "WARN") == copyinstr(arg0)/
{
    printf("warning: %s\n", copyinstr(arg1));
}
