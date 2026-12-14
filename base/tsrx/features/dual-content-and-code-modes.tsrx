export function ContributorsDocument() @{
  const items = ['Ada', 'Lin']

  <>
    <article>
      <h1>Contributors</h1>
      <ul>
        @for (const item of items; key item) {
          <li>{item}</li>
        }
      </ul>
    </article>
  </>
}
