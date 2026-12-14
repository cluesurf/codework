int main() {
    int right_associated = 2 ** 3 ** 2;
    int simple_power = 3 ** 4;
    int negated_power = -2 ** 2;
    int grouped_negative = (-2) ** 2;
    write("2**3**2=%d 3**4=%d -2**2=%d (-2)**2=%d\n",
          right_associated, simple_power, negated_power, grouped_negative);
    return 0;
}
