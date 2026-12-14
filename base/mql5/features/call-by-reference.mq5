void SwapValues(int &left, int &right) {
   int saved = left;
   left = right;
   right = saved;
}

void OnStart() {
   int alpha = 10;
   int beta = 25;
   SwapValues(alpha, beta);
   Print("alpha=", alpha, " beta=", beta);
}
