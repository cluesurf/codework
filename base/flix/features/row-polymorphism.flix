def addBadge(rec: { name = String | r }): { badge = String, name = String | r } =
    { +badge = "vip" | rec }

def main(): Unit \ IO =
    let full = addBadge({ name = "Ada", age = 36 });
    let minimal = addBadge({ name = "Lin" });
    println((full#name, full#age, full#badge));
    println((minimal#name, minimal#badge))
