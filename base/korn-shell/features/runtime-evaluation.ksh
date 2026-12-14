#!/usr/bin/env ksh
expr_source="6 * 7"
eval "(( result = $expr_source ))"
print "$result"
