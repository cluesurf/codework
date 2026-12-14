trait Summarizable[a] {
    pub def summary(item: a): String
}

enum Article(String)

instance Summarizable[Article] {
    pub def summary(item: Article): String = match item {
        case Article.Article(title) => "Article: ${title}"
    }
}

def formatSummary(item: a): String with Summarizable[a] =
    Summarizable.summary(item)

def main(): Unit \ IO =
    println(formatSummary(Article.Article("Notes")))
