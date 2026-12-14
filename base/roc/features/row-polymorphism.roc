module [set_vip_badge, add_badge]

# Row variable `r` preserves all unmentioned fields such as `age` across record updates.
set_vip_badge : { name : Str, badge : Str }r -> { name : Str, badge : Str }r
set_vip_badge = |record|
    { record & badge: "vip" }

# Accepts any record containing `name` while preserving its full open row `r`.
add_badge : { name : Str }r -> { record : { name : Str }r, badge : Str }
add_badge = |record|
    { record, badge: "vip" }

ada = set_vip_badge({ name: "Ada", age: 36, badge: "member" })
lin = add_badge({ name: "Lin" })

expect ada.age == 36 && ada.badge == "vip"
expect lin.record.name == "Lin" && lin.badge == "vip"
