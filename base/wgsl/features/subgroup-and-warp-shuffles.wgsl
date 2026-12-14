enable subgroups;

fn sumSubgroup4(laneValue: i32) -> i32 {
    var sum = laneValue;
    sum += subgroupShuffleDown(sum, 2u);
    sum += subgroupShuffleDown(sum, 1u);
    return sum;
}
