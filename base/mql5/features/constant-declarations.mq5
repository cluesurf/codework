const int MAX_RETRIES = 3;

int TotalAttempts(int extra) {
   return MAX_RETRIES + extra;
}

void OnStart() {
   Print(TotalAttempts(2));
}
