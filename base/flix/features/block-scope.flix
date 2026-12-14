def blockScopeDemo(): (Int32, Int32) =
    let total = 10;
    let innerTotal = {
        let total = 25;
        total
    };
    (innerTotal, total)

def main(): Unit \ IO =
    println(blockScopeDemo())
