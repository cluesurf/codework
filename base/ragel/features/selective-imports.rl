%%{
  machine use_stats;
  # Import only the min and max machines from stats.rl, omitting stats_abs
  include stats_min "stats.rl";
  include stats_max "stats.rl";
  main := stats_min | stats_max;
  write data;
}%%
