functions {
  // Returns tier code: 3 = hot, 2 = mild, 1 = cold.
  int classify(real temperature) {
    int tier = temperature >= 30.0 ? 3 : (temperature >= 15.0 ? 2 : 1);
    return tier;
  }
}

generated quantities {
  int hot_tier = classify(32.0);  // 3
  int mild_tier = classify(20.0); // 2
  int cold_tier = classify(5.0);  // 1
}
