const items: readonly string[] = ["Ada", "Lin"];

export function renderDocument() {
  return (
    <article>
      <h1>Contributors</h1>
      <ul>
        {items.map((item) => (
          <li key={item}>{item}</li>
        ))}
      </ul>
    </article>
  );
}
