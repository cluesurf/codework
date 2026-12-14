#!/bin/csh -f
set ok1 = 1
set ok2 = 0
set state = "failed"

if ( ! $ok1 ) goto cleanup
if ( ! $ok2 ) goto cleanup
set state = "completed"

cleanup:
echo "cleanup ran ($state)"
