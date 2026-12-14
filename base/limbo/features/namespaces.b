Csv: module {
    format: fn(x: string): string;
};
Tsv: module {
    format: fn(x: string): string;
};

run(csv: Csv, tsv: Tsv): (string, string) {
    a := csv->format("ada,1843");
    b := tsv->format("ada\t1843");
    return (a, b);
}
