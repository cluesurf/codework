import type { ReactElement } from "react";

type TitleProps = { readonly children: string };
type BookProps = { readonly id: string; readonly children: ReactElement<TitleProps> };
type CatalogProps = { readonly version: string; readonly children: ReactElement<BookProps> };

export const Title = ({ children }: TitleProps) => <span>{children}</span>;
export const Book = ({ id, children }: BookProps) => <article data-id={id}>{children}</article>;
export const Catalog = ({ version, children }: CatalogProps) => (
  <section data-version={version}>{children}</section>
);

export const catalogTree: ReactElement<CatalogProps> = (
  <Catalog version="1">
    <Book id="b1">
      <Title>Signals</Title>
    </Book>
  </Catalog>
);

export function queryBook(): { id: string; title: string } {
  const book = catalogTree.props.children;
  return { id: book.props.id, title: book.props.children.props.children };
}

console.log(queryBook());
