/* Non-destructive probes run by default; destructive actions require -w */
#pragma D option quiet

syscall::open*:entry
/copyinstr(arg0) == "./config.json"/
{
    printf("read permitted: %s by %s\n", copyinstr(arg0), execname);
}

/* Destructive calls like system() are denied unless invoked with dtrace -w */
