define module csv
  export format;
end module;

define module tsv
  export format;
end module;

define module main
  use dylan;
  use csv, prefix: "csv-";
  use tsv, prefix: "tsv-";
end module;

// Inside module main:
csv-format("ada");
tsv-format("ada");
