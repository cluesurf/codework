export function concat(first, separator, last = '') {
  return first + separator + last
}

export const fullName = 'Ada' + ' ' + 'Lovelace'
export const version = 'v' + '2'

export function AuthorTag() {
  return <span>{fullName + ' (' + version + ')'}</span>
}
