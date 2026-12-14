% The + operator concatenates String_Type values directly
variable first = "Ada";
variable last = "Lovelace";
variable full_name = first + " " + last;
variable tag = "v" + "2";

vmessage("full_name = %s", full_name);
vmessage("tag       = %s", tag);
