sub runWithTrace {
    my @trace;
    {
        @trace.push('open');
        LEAVE { @trace.push('close'); }
        @trace.push('work');
    }
    @trace
}

say runWithTrace().raku;
