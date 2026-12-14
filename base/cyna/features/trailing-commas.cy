fn join_two(
    first: string,
    second: string,
): string {
    return first + "-" + second;
}

const colors: [3]string = [
    "red",
    "green",
    "blue",
];

const pair: string = join_two(colors[0], colors[2]);
