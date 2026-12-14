local
   fun {NormalizeSign Text}
      case Text of &- | Rest then &~ | Rest
      else Text
      end
   end
   fun {ParsePositive Text}
      Value = {String.toInt {NormalizeSign Text}}
   in
      if Value =< 0 then
         raise nonPositive(Value) end
      else
         Value
      end
   end
   fun {SafePositive Text}
      try
         {ParsePositive Text}
      catch _ then
         0
      end
   end
in
   {System.show {SafePositive "12"}}
   {System.show {SafePositive "-4"}}
end
