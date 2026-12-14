async function scopedSum(): Promise<number> {
  const controller = new AbortController()
  try {
    const [left, right] = await Promise.all([
      Promise.resolve(2 * 21),
      Promise.resolve(1 + 1),
    ])
    return left + right
  } finally {
    controller.abort()
  }
}

void scopedSum().then(total => console.log(total))
