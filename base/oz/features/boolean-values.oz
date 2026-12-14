local
   IsReady = true
   HasError = false
   CanProceed = IsReady andthen {Not HasError}
   ShouldRetry = {Not IsReady} orelse HasError
   GreaterCheck = false orelse (3 > 5)
   IsTrueBool = {IsBool true}
   IsIntBool = {IsBool 1}
in
   {System.show CanProceed}
   {System.show ShouldRetry}
   {System.show GreaterCheck}
   {System.show IsTrueBool}
   {System.show IsIntBool}
end
