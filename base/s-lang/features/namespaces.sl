% Named namespaces isolate identically named functions accessed via ns->symbol
implements("csv");
static define format(fields)
{
   return strjoin(fields, ",");
}

implements("tsv");
static define format(fields)
{
   return strjoin(fields, "\t");
}

use_namespace("Global");
variable fields = ["a", "b"];
vmessage("csv: %s", csv->format(fields));
vmessage("tsv: %s", tsv->format(fields));
