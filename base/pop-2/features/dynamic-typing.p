comment Runtime values carry dynamic type tags across rebindings;
vars slot num_sum str_len;
10 -> slot;
slot + 5 -> num_sum;
'ten' -> slot;
datalength(slot) -> str_len;
num_sum =>
str_len =>
