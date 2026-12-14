type EventName = 'click' | 'focus'
type EventKey<T extends string> = `on${Capitalize<T>}`

function registerEvent(key: EventKey<EventName>): string {
  return `registered ${key}`
}

console.log(registerEvent('onClick'))
