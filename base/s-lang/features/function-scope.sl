% Local variables in S-Lang are function-scoped regardless of the nested block of declaration
define pick_label(flag)
{
   if (flag)
   {
      variable label = "ready";
   }
   % label stays in scope for the entire function body (NULL when unassigned)
   return label;
}

vmessage("pick_label(1) = %S", pick_label(1));
vmessage("pick_label(0) = %S", pick_label(0));
