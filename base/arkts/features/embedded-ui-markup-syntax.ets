@Component
export struct UserBadge {
  @Prop name: string = "Ada";
  @Prop active: boolean = true;

  build(): void {
    Row() {
      Text(this.name)
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .fontColor(this.active ? Color.Green : Color.Gray);
    }
    .padding({ left: 8, right: 8, top: 4, bottom: 4 })
    .borderRadius(12)
    .backgroundColor(0xF0F4F8);
  }
}
