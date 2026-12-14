xquery version "3.1";

(: xquery-language-server reports hover signature local:greet($name as xs:string) as xs:string :)
(: and provides go-to-definition across imported XQuery library modules over LSP :)
declare function local:greet($name as xs:string) as xs:string {
  "Hello, " || $name || "!"
};

local:greet("Ada")
