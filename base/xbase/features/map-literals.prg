FUNCTION LookupHttps()
   LOCAL hPorts := { "http" => 80, "https" => 443, "ssh" => 22 }

   RETURN hPorts[ "https" ]  // Returns 443
