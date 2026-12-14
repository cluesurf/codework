xquery version "3.1";

(: Compiled to JVM bytecode by BaseX or Saxon-EE and executed on the JVM :)
(: Run: basex hello.xq  or  java -cp saxon-he.jar net.sf.saxon.Query -q:hello.xq :)
declare function local:hello($name as xs:string) as xs:string {
  "Hello, " || $name || "!"
};

local:hello("Ada")
