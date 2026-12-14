/* Boolean expressions evaluate to 1 (true) or 0 (false) */
BEGIN
{
    int is_ready = 1;
    int has_error = 0;

    printf("ready_ok=%d blocked=%d\n",
        is_ready && !has_error,
        !is_ready || has_error);
    exit(0);
}
