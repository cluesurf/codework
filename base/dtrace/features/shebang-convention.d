#!/usr/sbin/dtrace -s
#pragma D option quiet

BEGIN
{
    printf("ok\n");
    exit(0);
}
