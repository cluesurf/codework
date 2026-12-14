trait Summarizable {
    abstract String title()

    String summary() {
        return "Article: ${title()}"
    }
}

class Article implements Summarizable {
    final String heading

    Article(String heading) {
        this.heading = heading
    }

    @Override
    String title() { heading }
}

String printSummary(Summarizable item) {
    return item.summary()
}

assert printSummary(new Article('Notes')) == 'Article: Notes'
println printSummary(new Article('Notes'))
