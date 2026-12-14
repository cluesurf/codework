type named<'a> = {.. "name": string} as 'a

type badged<'a> = {
  record: 'a,
  badge: string,
}

let addBadge = (record: named<'a>): badged<'a> => {
  let wrapped: badged<'a> = {record, badge: "vip"}
  wrapped
}

let ada = {"name": "Ada", "age": 36}
let lin = {"name": "Lin"}

let badgedAda = addBadge(ada)
let badgedLin = addBadge(lin)

// The open row type preserves the unmentioned `"age": int` field on `badgedAda.record`.
assert(badgedAda.record["name"] == "Ada" && badgedAda.record["age"] == 36)
assert(badgedAda.badge == "vip" && badgedLin.badge == "vip")
Console.log((badgedAda.record["age"], badgedAda.badge, badgedLin.record["name"]))
