String formatId(Integer|String id)
        => switch (id)
           case (is Integer) "#``id``"
           case (is String) "@``id``";

shared void run() {
    print(formatId(42));
    print(formatId("ada"));
}
