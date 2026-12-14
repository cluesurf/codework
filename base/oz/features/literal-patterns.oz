local
   fun {HttpLabel Code}
      case Code
      of 200 then "ok"
      [] 404 then "not_found"
      [] 500 then "server_error"
      else "other"
      end
   end
in
   {System.showInfo {HttpLabel 200}}
   {System.showInfo {HttpLabel 404}}
   {System.showInfo {HttpLabel 418}}
end
