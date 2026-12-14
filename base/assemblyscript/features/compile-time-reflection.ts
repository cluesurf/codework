export class User {
  id: i32;
  name: string;

  constructor(id: i32, name: string) {
    this.id = id;
    this.name = name;
  }
}

export function fieldNames<T>(): Array<string> {
  const names = new Array<string>();
  if (isDefined(changetype<T>(0).id)) names.push("id");
  if (isDefined(changetype<T>(0).name)) names.push("name");
  return names;
}

export function fieldCount<T>(): i32 {
  return fieldNames<T>().length;
}

const names = fieldNames<User>();
assert(nameof<User>() == "User");
assert(fieldCount<User>() == 2 && names[0] == "id" && names[1] == "name");
assert(offsetof<User>("name") >= sizeof<i32>());
