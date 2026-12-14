<cfscript>
user = { profile: { city: "Berkeley" } };
emptyUser = {};
cityA = user?.profile?.city ?: "unknown";
cityB = emptyUser?.profile?.city ?: "unknown";
writeOutput(cityA & ", " & cityB);
</cfscript>
