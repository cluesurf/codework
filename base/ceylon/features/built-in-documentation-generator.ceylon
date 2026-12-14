// Generate browsable HTML API docs with Ceylon's built-in doc tool:
// ceylon doc com.example.pricing

"Adds a percentage tax [[rate]] to a base [[price]] and returns the total."
shared Float addTax(
    "Base price before tax."
    Float price,
    "Tax rate as a decimal fraction such as `0.08`."
    Float rate)
        => price * (1.0 + rate);

shared void run() {
    print(addTax(100.0, 0.08));
}
