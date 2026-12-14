% Compound assignment evaluates the target index expression exactly once
private variable call_counter = 0;

define get_index()
{
   call_counter++;
   return 1;
}

define bump_slot(counts, index_fn)
{
   counts[(@index_fn)()] += 5;
   return counts;
}

variable counts = [10, 20];
counts = bump_slot(counts, &get_index);
vmessage("counts=[%d, %d] calls=%d", counts[0], counts[1], call_counter);
