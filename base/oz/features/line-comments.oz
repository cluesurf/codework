local
   % Double an integer input and return the product.
   fun {DoubleValue N}
      N * 2 % multiply input by 2
   end
in
   {System.show {DoubleValue 6}}
   {System.show {DoubleValue ~3}}
end
