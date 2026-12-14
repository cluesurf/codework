{* Double-quoted string interprets escape sequences like \" and \n *}
{$greeting = "Hello, \"world\"\n"}
<pre>{$greeting|escape}</pre>
<span>{$greeting|strlen}</span>
