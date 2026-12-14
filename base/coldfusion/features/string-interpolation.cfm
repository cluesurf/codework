<cfscript>
string function formatStatus(required string name, required numeric unreadCount) {
    return "Hello, #name# (#unreadCount# unread)";
}

writeOutput(formatStatus("Ada", 3));
</cfscript>
