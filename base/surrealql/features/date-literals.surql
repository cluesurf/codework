LET $landing = d'1969-07-20T00:00:00Z';

RETURN {
  year: time::year($landing),
  month: time::month($landing),
  day: time::day($landing),
};
