/* Sample user-space call stacks at 997 Hz to attribute CPU hotspots to fib */
profile-997
/pid == $target/
{
    @stacks[ustack()] = count();
}

END
{
    printa(@stacks);
}
