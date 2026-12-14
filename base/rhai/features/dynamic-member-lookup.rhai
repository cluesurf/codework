// Rhai object maps translate dot access directly into dictionary lookups.
let bag = #{
    host: "localhost",
    port: "8080",
};

let host = bag.host;
let missing = bag.missing;

print(host);          // localhost
print(missing == ()); // true
