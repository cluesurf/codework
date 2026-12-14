define module app
  use dylan;
  use stats, import: { min, max };
end module;

// Inside module app:
min(3, 7); // 3
// abs(-3) is an unbound-name error because abs was not imported
