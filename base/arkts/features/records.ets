export class Book {
  readonly title: string;
  readonly pages: number;

  constructor(title: string, pages: number) {
    this.title = title;
    this.pages = pages;
  }
}

export function summarizeBook(book: Book): string {
  return `${book.title} (${book.pages} pages)`;
}

const sicp: Book = new Book("SICP", 657);
console.log(summarizeBook(sicp));
