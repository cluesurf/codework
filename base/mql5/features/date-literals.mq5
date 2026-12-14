void OnStart() {
   datetime landing = D'1969.07.20 00:00:00';
   MqlDateTime parts;
   TimeToStruct(landing, parts);
   Print(parts.year, "-", parts.mon, "-", parts.day);
}
