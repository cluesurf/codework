local
   proc {OrderedTriple Root}
      A B C
   in
      Root = sol(a:A b:B c:C)
      [A B C] ::: 1#3
      {FD.distinct [A B C]}
      A <: B
      B <: C
      {FD.distribute ff [A B C]}
   end
in
   {System.show {Search.base.all OrderedTriple}}
end
