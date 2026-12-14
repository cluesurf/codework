/* Sigils: $ for macro parameters and @ for lock-free aggregations */
BEGIN
{
    this->count = $1;
    @scores["first"] = count();
    @scores["second"] = count();
    meta["active"] = 1;

    printf("count=%d active=%d\n", this->count, meta["active"]);
    printa(@scores);
    exit(0);
}
