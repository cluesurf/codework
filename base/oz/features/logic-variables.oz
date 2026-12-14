local
   proc {AppendRel Xs Ys Zs}
      choice
         Xs = nil
         Ys = Zs
      [] X Xr Zr in
         Xs = X | Xr
         Zs = X | Zr
         {AppendRel Xr Ys Zr}
      end
   end
   Solutions = {Search.base.one
      proc {$ Target}
         {AppendRel [1 2] Target [1 2 3 4]}
      end}
in
   {System.show Solutions}
end
