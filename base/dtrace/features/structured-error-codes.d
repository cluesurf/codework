/* Type mismatch triggers stable DTrace error code D_OP_INCOMPAT */
BEGIN
{
    int count;
    /* Compiler diagnostic [D_OP_INCOMPAT]:
     * operands have incompatible types: "int" = "string" */
    count = "abc";
    exit(0);
}
