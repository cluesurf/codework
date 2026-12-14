@ComponentV2
export struct OrderSummary {
  @Local price: number = 10;
  @Local quantity: number = 3;

  @Computed
  get total(): number {
    return this.price * this.quantity;
  }

  build(): void {
    Column() {
      Text(`Total: ${this.total}`);
      Button("Set quantity to 5")
        .onClick((): void => {
          this.quantity = 5;
        });
    }
  }
}
