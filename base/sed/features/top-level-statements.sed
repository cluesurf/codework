# Execute top-level stream commands in order without a main function
1{
    s/.*/6 * 7/
    s/6 \* 7/42/
    p
    q
}
