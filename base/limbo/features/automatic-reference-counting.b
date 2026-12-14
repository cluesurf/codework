TrackedBuffer: adt {
    label: string;
};

releaseDemo(): list of string {
    log: list of string = nil;
    first := ref TrackedBuffer("alpha");
    second := first;
    first = nil; # refcount drops from 2 to 1; buffer stays alive
    log = second.label :: log;
    second = nil; # refcount hits 0; Dis VM reclaims buffer immediately
    return log;
}
