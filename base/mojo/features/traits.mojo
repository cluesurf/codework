trait Summarizable:
    fn summary(self) -> String:
        pass


@fieldwise_init
struct Article(Summarizable, Copyable, Movable):
    var title: String

    fn summary(self) -> String:
        return "Article: " + self.title


fn print_summary[T: Summarizable](item: T):
    print(item.summary())


fn main():
    print_summary(Article("Notes"))
