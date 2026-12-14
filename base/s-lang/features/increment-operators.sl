% S-Lang ++ increments numeric lvalues in place as a statement operator
variable counter = 5;
variable before = counter;
counter++;
vmessage("before=%d counter_after_post=%d", before, counter);

++counter;
variable after = counter;
vmessage("after=%d counter_after_pre=%d", after, counter);
