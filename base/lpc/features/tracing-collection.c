string collect_cycles() {
  mapping tail = ([ "name": "tail" ]);
  mapping middle = ([ "name": "middle", "next": tail ]);
  mapping head = ([ "name": "head", "next": middle ]);
  mapping orphan_a = ([ "name": "a" ]);
  mapping orphan_b = ([ "name": "b", "next": orphan_a ]);
  orphan_a["next"] = orphan_b;
  orphan_a = 0; orphan_b = 0;
  garbage_collection();
  return head["next"]["next"]["name"];
}
