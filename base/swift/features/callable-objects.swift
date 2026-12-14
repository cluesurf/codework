struct LinearScale {
    let factor: Int
    let offset: Int

    func callAsFunction(_ input: Int) -> Int {
        factor * input + offset
    }
}

let scale = LinearScale(factor: 3, offset: 2)
print(scale(5))
print(scale(0))
