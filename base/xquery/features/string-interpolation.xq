xquery version "3.1";

declare function local:format-status(
  $name as xs:string,
  $unread-count as xs:integer
) as xs:string {
  ``[Hello, `{$name}` (`{$unread-count}` unread)]``
};

local:format-status("Ada", 3)
