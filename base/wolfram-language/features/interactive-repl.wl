(* Interactive wolframscript session preserves definitions across prompts:
   In[1]:= x = 21
   Out[1]= 21
   In[2]:= x * 2
   Out[2]= 42 *)
replInput[lines_List] := Last[ToExpression /@ lines];

Print[replInput[{"x = 21", "x * 2"}]]; (* 42 *)
