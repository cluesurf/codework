export function renderDocument() {
  const items = ['Ada', 'Lin']
  return (
    <section>
      <h1>Authors</h1>
      <ul>
        {items.map((item) => (
          <li key={item}>{item}</li>
        ))}
      </ul>
    </section>
  )
}
