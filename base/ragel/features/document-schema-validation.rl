#include <stdbool.h>
#include <string.h>

bool validateInvoice(const char *xml) {
  int cs = 0; bool valid = false;
  const char *p = xml, *pe = xml + strlen(xml), *eof = pe;
  %%{
    machine invoice_schema;
    id_attr = "id=\"" [A-Za-z0-9\-]+ "\"";
    item_el = "<item>" [0-9]+ "</item>";
    main := "<invoice " id_attr '>' item_el+ "</invoice>" %{ valid = true; };
    write data;
    write init;
    write exec;
  }%%
  return valid;
}
