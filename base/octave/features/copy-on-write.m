original = [10, 20, 30];
copy = original;
copy(1) = 99;

printf("original=[%d %d %d]\n", original(1), original(2), original(3));
printf("copy=[%d %d %d]\n", copy(1), copy(2), copy(3));
