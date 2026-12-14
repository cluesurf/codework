/* OpenEdge GUI for .NET hosts CLR classes directly in the shared runtime process */
USING System.Collections.ArrayList.

DEFINE VARIABLE items AS System.Collections.ArrayList NO-UNDO.

items = NEW System.Collections.ArrayList().
items:Add("alpha").
items:Add("beta").

PUT UNFORMATTED "size=" STRING(items:Count) SKIP. /* 2 */
