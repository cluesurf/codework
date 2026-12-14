void OnStart() {
   int counter = 5;
   int before = counter++;
   int after = ++counter;
   Print("before=", before, " after=", after, " counter=", counter);
}
