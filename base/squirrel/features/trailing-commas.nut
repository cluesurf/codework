local colors = [
    "red",
    "green",
    "blue",
];

local labels = {
    first = "red",
    second = "blue",
};

function joinTwo(first, second) {
    return first + "-" + second;
}

print(colors.len() + ": " + joinTwo(colors[0], labels.second) + "\n");
