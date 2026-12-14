let user_with_city = #{ profile: #{ city: "Portland" } };
let user_without_profile = #{};

let city_a = user_with_city?.profile?.city ?? "unknown";
let city_b = user_without_profile?.profile?.city ?? "unknown";

print(city_a); // Portland
print(city_b); // unknown
