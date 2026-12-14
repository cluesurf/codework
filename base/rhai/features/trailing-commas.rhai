let colors = [
    "red",
    "green",
    "blue",
];

fn joinTwo(
    first,
    second,
) {
    `${first}-${second}`
}

print(colors.len());                 // 3
print(joinTwo(colors[0], colors[2])); // red-blue
