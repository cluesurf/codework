// Brace-delimited interface and dictionary blocks define scopes
dictionary ClampBounds {
  double low = 0.0;
  double high = 1.0;
};

[Exposed=(Window, Worker)]
interface NumericRange {
  double clamp(double value, double low, double high);
};
