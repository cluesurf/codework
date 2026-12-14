export interface Book {
  readonly title: string;
  readonly pages: number;
}

export function formatBook(book: Book): string {
  return `${book.title} (${book.pages} pages)`;
}

export const sicp: Book = { title: "SICP", pages: 657 };
console.log(formatBook(sicp));
