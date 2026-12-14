// Plain JavaScript uses tagged template literals (as in Lit and htm) for inline UI markup.
function escapeText(value) {
  return String(value)
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
}

function html(strings, ...values) {
  return {
    markup: strings.reduce((output, chunk, index) => {
      const value = index < values.length ? escapeText(values[index]) : ''
      return output + chunk + value
    }, ''),
  }
}

function UserBadge(name, active) {
  const className = active ? 'badge' : 'badge inactive'
  return html`<div class="${className}"><span>${name}</span></div>`
}

function renderMarkup(node) {
  return node.markup
}

console.log(renderMarkup(UserBadge('Ada', true)))
